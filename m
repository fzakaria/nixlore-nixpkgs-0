From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vvvvvv
Date: Thu, 11 Jun 2026 04:09:11 +0000
Message-ID: <529759.c4677095909@nixpkgs.nixlore.dev>
In-Reply-To: <529759@nixpkgs.nixlore.dev>
References: <529759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529759#issuecomment-4677095909
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the AUR packages [`vvvvvv`](https://aur.archlinux.org/packages/vvvvvv) and [`vvvvvv-git`](https://aur.archlinux.org/packages/vvvvvv-git) also appear to have the same issue; this isn't something that's limited to the version currently in nixpkgs

since nobody else is allowed to distribute the assets officially, my thoughts are that we'd either need to find some way to bypass the JS challenge or inform users that they have to provide `data.zip` themselves, such as what [`balatro`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ba/balatro/package.nix#L26-L59) does.
