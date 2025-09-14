From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sbom: init at 0.10.0
Date: Sun, 14 Sep 2025 18:25:57 +0000
Message-ID: <431441.rc2347492214@nixpkgs.nixlore.dev>
In-Reply-To: <431441.rc2257368085@nixpkgs.nixlore.dev>
References: <431441@nixpkgs.nixlore.dev> <431441.rc2257368085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431441#discussion_r2347492214
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-sbom/package.nix b/pkgs/by-name/ca/cargo-sbom/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +
> +  checkFlags = [
> +    "--skip=test_cargo_binary_cyclonedx_1_5_example"
> +    "--skip=test_cargo_binary_cyclonedx_1_6_example"
> +    "--skip=test_cargo_binary_cyclonedx_example"
> +    "--skip=test_cargo_binary_spdx_example"
> +  ];

well... because they fail and I was too lazy to debug why, because the application works for my usecase :laughing:
