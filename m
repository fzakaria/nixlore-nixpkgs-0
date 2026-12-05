From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.14.0 -> 3.14.1
Date: Sat, 05 Dec 2026 10:46:04 +0000
Message-ID: <594029.rc4810556478@nixpkgs.nixlore.dev>
In-Reply-To: <594029.patch.461b287bdb3e@nixpkgs.nixlore.dev>
References: <594029@nixpkgs.nixlore.dev> <594029.patch.461b287bdb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594029#discussion_r4810556478
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collision/package.nix b/pkgs/by-name/co/collision/package.nix
> @@ -21,13 +21,13 @@
>  
>  crystal.buildCrystalPackage rec {
>    pname = "Collision";
> -  version = "3.14.0";
> +  version = "3.14.1";
>  
>    src = fetchFromGitHub {

```suggestion
  src = fetchFromCodeberg {
```
