From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 14 Apr 2026 08:26:46 +0000
Message-ID: <454333.rc3078095658@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc2981069552@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc2981069552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3078095658
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -319,3 +319,22 @@ A readonly attribute that concatenates all CPE parts in one string.
>  #### `meta.identifiers.possibleCPEs` {#var-meta-identifiers-possibleCPEs}
>  
>  A readonly attribute containing the list of guesses for what CPE for this package can look like. It includes all variants of version handling mentioned above. Each item is an attrset with attributes `cpeParts` and `cpe` for each guess.
> +
> +### Package URL {#sec-meta-identifiers-purl}
> +
> +[Package-URL](https://github.com/package-url/purl-spec) (PURL) is a specification to reliably identify and locate software packages. Through identification of software packages, additional (non-major) use cases are e.g. software license cross-verification via third party databases or initial vulnerability response management. Package URL's shall default to the mkDerivation.src, as the original consumed software package is the single point of truth.

@RossComputerGuy it would be helpful that the SBOM team meets and agrees on an approach. CRA is due in september this year and this should get included in nixos 26.05 - at least the reduced fetcher part
