From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update license metadata section with modern practices
Date: Tue, 13 Oct 2026 16:11:02 +0000
Message-ID: <573331.rc4261097301@nixpkgs.nixlore.dev>
In-Reply-To: <573331.patch.c720148d60fc@nixpkgs.nixlore.dev>
References: <573331@nixpkgs.nixlore.dev> <573331.patch.c720148d60fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573331#discussion_r4261097301
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -77,15 +77,18 @@ A link or a list of links to the location of Changelog for a package. A link may
> [...]
>  
> -- Single license referenced by attribute (preferred) `lib.licenses.gpl3Only`.
> -- Single license referenced by its attribute shortName (frowned upon) `"gpl3Only"`.
> -- Single license referenced by its attribute spdxId (frowned upon) `"GPL-3.0-only"`.
> -- Multiple licenses referenced by attribute (preferred) `with lib.licenses; [ asl20 free ofl ]`.
> -- Multiple licenses referenced as a space delimited string of attribute shortNames (frowned upon) `"asl20 free ofl"`.
> +- Single license covering the entire package: `lib.licenses.gpl3Only`.
> +- Multiple licenses covering different parts of the package: `with lib.licenses; [ asl20 free ofl ]`.

This is case is also coverd by `AND`.
