From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: fix homepages [3/10]
Date: Sat, 26 Sep 2026 10:32:39 +0000
Message-ID: <566991.rc4111101163@nixpkgs.nixlore.dev>
In-Reply-To: <566991.patch.e1c46a15b08c@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev> <566991.patch.e1c46a15b08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991#discussion_r4111101163
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastd/package.nix b/pkgs/by-name/fa/fastd/package.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "Fast and Secure Tunneling Daemon";
> -    homepage = "https://projects.universe-factory.net/projects/fastd/wiki";
> +    homepage = "https://github.com/neocturne/fastd";

```suggestion
    homepage = "https://fastd.readthedocs.io/";
```

Not a full review 
 I would prefer the docs URL here.

Thanks for checking this :)
