From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin.apple-source-releases: 15.2 -> 15.6
Date: Fri, 24 Oct 2025 00:53:12 +0000
Message-ID: <454402.rc2458199581@nixpkgs.nixlore.dev>
In-Reply-To: <454402.rc2455690315@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev> <454402.rc2455690315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402#discussion_r2458199581
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix b/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
> @@ -109,6 +108,9 @@ mkAppleDerivation {
>      # `dsc_extractor` builds a dylib, but it includes a program that can perform cache extraction.
>      # This extracts just the driver into a file to make building the actual program easier.
>      ./patches/0006-Add-dsc_extractor_bin_cpp.patch
> +    # Fix mixing symbol for `mach_o::ChainedFixups::PointerFormat::writeChainEntry`,
> +    # which isn’t actually needed by `dyld_info` or `dsc_extractor`.

Typo. Fixed.
