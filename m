From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-desktopeditors: fonts installed in the system not found
Date: Sun, 08 Feb 2026 23:35:15 +0000
Message-ID: <488518.c3868564081@nixpkgs.nixlore.dev>
In-Reply-To: <488518@nixpkgs.nixlore.dev>
References: <488518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488518#issuecomment-3868564081
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is this comment in the derivation:
https://github.com/NixOS/nixpkgs/blob/23d72dabcb3b12469f57b37170fcbc1789bd7457/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix#L164
As well as 
https://github.com/NixOS/nixpkgs/blob/23d72dabcb3b12469f57b37170fcbc1789bd7457/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix#L50-L54
which makes me think potentially these are the only two dirs that get read (so for nixos only the user dir would matter)

If I install into ~/.local/share/fonts, those fonts do get read
