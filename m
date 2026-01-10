From: "n3tshift" <n3tshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openssh-askpass: init at 10.2.p1
Date: Sat, 10 Jan 2026 17:44:11 +0000
Message-ID: <478773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478773
X-GitHub-Login: n3tshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first time contrib, followed the official docs but reckon there's bound to be some mistakes even though it does build locally with `nix-build`. not sure if it will work but i have also enabled `nix-update-script` for automatic package updates as per the guide

main reasoning for trying to get this in nixpkgs is:

1) it uses the official openssh (contrib) sources;
2) doesn't rely on 3rd-party github projects;
3) looks more modern than the likes of x11_ssh_askpass;
4) other distros such as alpine provide it as well

set myself as the maintainer in the process. let me know if any of this needs adjustments

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478773
base-commit: 23e4fab8788f8b002557738e5810614148b99064
