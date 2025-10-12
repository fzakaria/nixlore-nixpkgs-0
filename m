From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 02:42:03 +0000
Message-ID: <448561.rc2423295529@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.977fa287f1b7@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.977fa287f1b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423295529
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
> @@ -0,0 +1,254 @@
> [...]
> +    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/base-toolkit-download.html?packages=oneapi-toolkit&oneapi-toolkit-os=linux&oneapi-lin=offline";
> +  };
> +
> +  passthru.tests = {
> +    mkl-libs = stdenv.mkDerivation {
> +      name = "intel-oneapi-test-mkl-libs";
> +      unpackPhase = ''
> +        cp ${./test.c} test.c

> [!IMPORTANT]
> This is a blocking review comment.

Linter failed because this file doesn't exist
