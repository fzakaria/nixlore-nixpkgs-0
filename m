From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: drop gnome-themes-extra dependency
Date: Wed, 29 Oct 2025 11:16:29 +0000
Message-ID: <452559.c3460990789@nixpkgs.nixlore.dev>
In-Reply-To: <452559@nixpkgs.nixlore.dev>
References: <452559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452559#issuecomment-3460990789
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it isn't used by the current nix derivation, right? If I look at the `install.sh` script, `libadwaita` is not used by default and we don't pass it?

If it is used after all, could we replace `gnome-themes-extra` with `libadwaita` instead if that's the only thing that's needed?
