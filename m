From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friction-graphics: 1.0.0-rc3 -> 1.0.0, modernize
Date: Wed, 25 Nov 2026 03:34:49 +0000
Message-ID: <592663.rc4690058898@nixpkgs.nixlore.dev>
In-Reply-To: <592663.patch.41acc3427354@nixpkgs.nixlore.dev>
References: <592663@nixpkgs.nixlore.dev> <592663.patch.41acc3427354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592663#discussion_r4690058898
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -22,17 +22,16 @@
> [...]
> -  version = "1.0.0-rc.3";
> +  version = "1.0.0";
>    src = fetchFromGitHub {
>      owner = "friction2d";
>      repo = "friction";
> -    rev = "v${version}";
> -    hash = "sha256-JUDqjUhtYiDll7bTNmYCItT8eQHS5pV38OwqiTXKowM=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
