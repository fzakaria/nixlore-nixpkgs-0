From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: expose `tree-sitter.json`
Date: Tue, 10 Feb 2026 03:26:19 +0000
Message-ID: <442281.rc2785599332@nixpkgs.nixlore.dev>
In-Reply-To: <442281.rc2782787136@nixpkgs.nixlore.dev>
References: <442281@nixpkgs.nixlore.dev> <442281.rc2782787136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442281#discussion_r2785599332
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -162,6 +163,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      PREFIX=$out make install
>      ${lib.optionalString (!enableShared) "rm -f $out/lib/*.so{,.*}"}
>      ${lib.optionalString (!enableStatic) "rm -f $out/lib/*.a"}
> +
> +    mv docs/src/assets/schemas/config.schema.json $out/

Well, that PR landed, and we're now pulling that commit as a patch, so the approach I took here has now become necessary. Marking this resolved =)
