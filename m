From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hs-opentelemetry-{exporter-handle,exporter-in-memory,instrumentation-{conduit,hspec,persistent,postgresql-simple,tasty,wai},utils-exceptions}: unbreak
Date: Wed, 22 Apr 2026 19:43:33 +0000
Message-ID: <512285.rc3126495245@nixpkgs.nixlore.dev>
In-Reply-To: <512285.patch.3b986f928178@nixpkgs.nixlore.dev>
References: <512285@nixpkgs.nixlore.dev> <512285.patch.3b986f928178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512285#discussion_r3126495245
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -274744,9 +274744,7 @@ self: {
>        ];
>        description = "Wiki using happstack, git or darcs, and pandoc";
>        license = "GPL";
> -      maintainers = [
> -        lib.maintainers.sternenseemann
> -      ];
> +      maintainers = [ lib.maintainers.sternenseemann ];

Did nixfmt change?
