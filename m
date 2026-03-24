From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: default to `emptyValue`
Date: Tue, 24 Mar 2026 13:03:40 +0000
Message-ID: <500104.rc2981415706@nixpkgs.nixlore.dev>
In-Reply-To: <500104.rc2979855801@nixpkgs.nixlore.dev>
References: <500104@nixpkgs.nixlore.dev> <500104.rc2979855801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500104#discussion_r2981415706
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -3393,6 +3393,55 @@ runTests {
> [...]
> +        inherit
> +          (evalModules {
> +            modules = [ module ];
> +          })
> +          options
> +          ;
> +      in
> +      filter (

the structure we got here is a little different, but i made it a bit simpler now
