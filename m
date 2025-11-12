From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odmpy: init at 0.8.1, python3.pkgs.iso639-lang: init at 2.6.3
Date: Wed, 12 Nov 2025 08:05:28 +0000
Message-ID: <460870.rc2517310086@nixpkgs.nixlore.dev>
In-Reply-To: <460870.patch.e036c2c76ac7@nixpkgs.nixlore.dev>
References: <460870@nixpkgs.nixlore.dev> <460870.patch.e036c2c76ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460870#discussion_r2517310086
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odmpy/package.nix b/pkgs/by-name/od/odmpy/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    # https://github.com/ping/odmpy/blob/0.8.0/.github/workflows/lint-test.yml#L85
> +    ${bash}/bin/bash ./run_tests.sh
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "A simple command line manager for OverDrive/Libby loans. Download your library loans from the command line";

```suggestion
    description = "Simple command line manager for OverDrive/Libby loans";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
