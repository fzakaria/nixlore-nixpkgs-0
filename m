From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meh: fix version scheme
Date: Sun, 26 Jul 2026 00:47:29 +0000
Message-ID: <545788.rc3651380925@nixpkgs.nixlore.dev>
In-Reply-To: <545788.patch.a6c5047f4ff7@nixpkgs.nixlore.dev>
References: <545788@nixpkgs.nixlore.dev> <545788.patch.a6c5047f4ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545788#discussion_r3651380925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meh/package.nix b/pkgs/by-name/me/meh/package.nix
> @@ -11,7 +11,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "meh";
> -  version = "unstable-2018-10-22";
> +  version = "0-unstable-2018-10-22";

```suggestion
  version = "0.3-unstable-2018-10-22";
```
