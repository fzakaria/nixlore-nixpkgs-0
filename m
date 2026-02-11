From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils: build failure
Date: Wed, 11 Feb 2026 16:38:24 +0000
Message-ID: <488689.c3885602525@nixpkgs.nixlore.dev>
In-Reply-To: <488689@nixpkgs.nixlore.dev>
References: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689#issuecomment-3885602525
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > unstable is using inetutils 2.6, is there any reason it shouldn't just be set back to 2.6 on stable?
> 
> [It's showing 2.7 for me](https://github.com/NixOS/nixpkgs/blob/2db38e08fdadcc0ce3232f7279bab59a15b94482/pkgs/by-name/in/inetutils/package.nix#L16)

If I replace the commit you're using with nixos-unstable it [[shows 2.6]](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/in/inetutils/package.nix). I might be misunderstanding smth about how Nixpkgs works tho.
