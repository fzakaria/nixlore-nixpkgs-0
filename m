From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.0
Date: Thu, 23 Apr 2026 23:40:54 +0000
Message-ID: <411219.rc3134578052@nixpkgs.nixlore.dev>
In-Reply-To: <411219.patch.f735a604b440@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev> <411219.patch.f735a604b440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#discussion_r3134578052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260423234054.6n9gU2n1SMOaH5K1YpxmegU5er8_u5PkV0WcHrinbxI@z>

> diff --git a/pkgs/by-name/mo/mongoc/package.nix b/pkgs/by-name/mo/mongoc/package.nix
> @@ -49,12 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  meta = {
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
