From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrpack-install: fix build on darwin, modernize
Date: Fri, 18 Sep 2026 02:02:18 +0000
Message-ID: <563889.rc4043141787@nixpkgs.nixlore.dev>
In-Reply-To: <563889.patch.cc6f2ff44a2a@nixpkgs.nixlore.dev>
References: <563889@nixpkgs.nixlore.dev> <563889.patch.cc6f2ff44a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563889#discussion_r4043141787
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrpack-install/package.nix b/pkgs/by-name/mr/mrpack-install/package.nix
> @@ -27,7 +24,7 @@ buildGoModule {
>    ldflags = [
>      "-s"
>      "-w"

`-s` implies `-w`
```suggestion
"-s"
```
