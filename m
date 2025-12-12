From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 5.2.13 -> 5.2.14
Date: Fri, 12 Dec 2025 12:03:09 +0000
Message-ID: <470107.c3646208910@nixpkgs.nixlore.dev>
In-Reply-To: <470107@nixpkgs.nixlore.dev>
References: <470107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470107#issuecomment-3646208910
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if related to nix: the source url (`https://download.kde.org/stable/krita/5.2.14/krita-5.2.14.tar.gz`) resolved to a dead KDE mirror when nix's curl trying to download it, I have to manually wget the source and add to nix store. Can you confirm if this also happens to you? (just in case it's a nix issue)

Apart from that this looks good, thank you!
