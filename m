From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Sat, 21 Feb 2026 19:56:14 +0000
Message-ID: <492100.rc2836546296@nixpkgs.nixlore.dev>
In-Reply-To: <492100.rc2830077134@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev> <492100.rc2830077134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#discussion_r2836546296
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
> @@ -33,6 +33,9 @@ let
>              allowVariants = !attrNamesOnly;
>              checkMeta = true;
>  
> +            # Silence the `x86_64-darwin` deprecation warning.
> +            allowDeprecatedx86_64Darwin = true;

Yes, we should do this.
