From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: add libraries `agda-stdlib-classes` and `agda-stdlib-meta`
Date: Wed, 11 Nov 2026 14:40:14 +0000
Message-ID: <586719.rc4539234668@nixpkgs.nixlore.dev>
In-Reply-To: <586719.patch.d70b44301fc8@nixpkgs.nixlore.dev>
References: <586719@nixpkgs.nixlore.dev> <586719.patch.d70b44301fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586719#discussion_r4539234668
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/standard-library-classes/default.nix b/pkgs/development/libraries/agda/standard-library-classes/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Wzeg5d527TXFgbInht4GdC2B24GLSEHuEt+23tM6dA8=";
> +  };
> +
> +  buildInputs = [ standard-library ];
> +
> +  meta = {
> +    homepage = "https://https://github.com/agda/agda-stdlib-classes";

```suggestion
    homepage = "https://github.com/agda/agda-stdlib-classes";
```
