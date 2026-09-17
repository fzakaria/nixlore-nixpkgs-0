From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binary cache server seemingly blocks proxy which speeds up connection for certain countries
Date: Thu, 17 Sep 2026 17:03:06 +0000
Message-ID: <564288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

China has very weird connection quality for some websites due to Great Firewall and ISP policy, and Chinese mirror for nix binary cache often misses some .nar files, so nix will download source code and compile it. It seems that nix binary cache server blocks proxies, so using Chinese mirror often results in missing .nar files then it downloads source code and compile it. If nix binary cache server allows proxy connections, it may speed up downloading and won't result in missing some .nar files when using 3rd-party mirror.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564288
