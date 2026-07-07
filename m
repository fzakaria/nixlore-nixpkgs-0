From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sneakerweb: init at 1.0.1
Date: Tue, 07 Jul 2026 17:23:07 +0000
Message-ID: <539297.rc3538416371@nixpkgs.nixlore.dev>
In-Reply-To: <539297.patch.b58dc364e97f@nixpkgs.nixlore.dev>
References: <539297@nixpkgs.nixlore.dev> <539297.patch.b58dc364e97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539297#discussion_r3538416371
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sneakerweb/package.nix b/pkgs/by-name/sn/sneakerweb/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "sneakerweb";
> +  version = "1.0.1";
> +
> +  src = fetchFromCodeberg {
> +    owner = "worm-blossom";
> +    repo = pname;

Do not use pname. 


```suggestion
    repo = "sneakerweb";
```
