From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autokey: fix package metadata and enable tests
Date: Tue, 05 May 2026 21:55:44 +0000
Message-ID: <514936.rc3191814399@nixpkgs.nixlore.dev>
In-Reply-To: <514936.patch.332d9470c800@nixpkgs.nixlore.dev>
References: <514936@nixpkgs.nixlore.dev> <514936.patch.332d9470c800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514936#discussion_r3191814399
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
> @@ -44,6 +48,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      setuptools
>    ];
>  
> +  nativeCheckInputs = with python3Packages; [
> +    pyqt5
> +    pyhamcrest
> +    pytestCheckHook
> +    pytest-cov

does pytest-cov-stub work?
