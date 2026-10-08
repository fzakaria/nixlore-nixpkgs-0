From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Thu, 08 Oct 2026 13:21:22 +0000
Message-ID: <565702.rc4219452386@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.021268748fbb@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.021268748fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4219452386
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
> @@ -165,6 +165,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +$ ls
> +Package.resolved  Package.swift  Sources
> +$ prefetch-swiftpm-deps Package.resolved
> +...
> +sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
> +```
> +
> +Note: `prefetch-swiftpm-deps` takes an optional third argument for where to save the dependencies.

third -> second
