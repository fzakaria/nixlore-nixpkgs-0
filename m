From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mise: 2026.8.6 -> 2026.9.18
Date: Sun, 27 Sep 2026 12:28:25 +0000
Message-ID: <565961.rc4115333932@nixpkgs.nixlore.dev>
In-Reply-To: <565961.patch.cd9ad348156b@nixpkgs.nixlore.dev>
References: <565961@nixpkgs.nixlore.dev> <565961.patch.cd9ad348156b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961#discussion_r4115333932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -74,33 +88,87 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    "--skip"
> +    "file::tests::un_dmg_extracts_app_without_license"
> +    # the copy probe symlinks /bin/cp, which the sandbox does not provide
> +    "--skip"
> +    "backend::spm::tests::test_inline_install_command_uses_install_environment"
> +    # chmods setuid, which the sandbox refuses
> +    "--skip"
> +    "system_install::tests::archive_boundary"

same as above
