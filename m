From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fix incorrect changelogs
Date: Tue, 28 Apr 2026 08:23:38 +0000
Message-ID: <514132.c4333537015@nixpkgs.nixlore.dev>
In-Reply-To: <514132@nixpkgs.nixlore.dev>
References: <514132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514132#issuecomment-4333537015
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Sigmanificient](https://github.com/Sigmanificient) , list correct type for changelog ?
> 
> ```
> git grep "changelog = \["
> pkgs/by-name/cr/cryptopp/package.nix:    changelog = [
> pkgs/by-name/fp/fplll/package.nix:    changelog = [
> pkgs/by-name/ki/kitty/package.nix:    changelog = [
> pkgs/by-name/li/libosmium/package.nix:    changelog = [
> pkgs/by-name/p1/p11-kit/package.nix:    changelog = [
> pkgs/by-name/pr/protozero/package.nix:    changelog = [
> ```


yes it is

https://github.com/NixOS/nixpkgs/blob/6ab8a6fd46fa56298ad16ec9b36cf6ab04413459/pkgs/stdenv/generic/check-meta.nix#L323-L326
