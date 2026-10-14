From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.libnvshmem: add "samples" and "test" outputs to reduce the closure size
Date: Wed, 14 Oct 2026 12:15:44 +0000
Message-ID: <573633.rc4270611102@nixpkgs.nixlore.dev>
In-Reply-To: <573633.rc4263056895@nixpkgs.nixlore.dev>
References: <573633@nixpkgs.nixlore.dev> <573633.rc4263056895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573633#discussion_r4270611102
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
> @@ -195,6 +201,9 @@ backendStdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      nixLog "moving top-level files in $out to $out/share"
>      mv -v "$out"/{changelog,git_commit.txt,License.txt,version.txt} "$out/share/"
> +
> +    moveToOutput "bin/examples" "$samples"
> +    moveToOutput "bin/perftest" "$tests"

Yes, but I should have been more careful. np
