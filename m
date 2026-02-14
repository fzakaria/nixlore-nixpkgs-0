From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rqbit: Add versionCheckHook and tests
Date: Sat, 14 Feb 2026 04:24:53 +0000
Message-ID: <490240.rc2806963891@nixpkgs.nixlore.dev>
In-Reply-To: <490240.patch.a6a6c79ccbc9@nixpkgs.nixlore.dev>
References: <490240@nixpkgs.nixlore.dev> <490240.patch.a6a6c79ccbc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490240#discussion_r2806963891
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
> @@ -41,7 +42,7 @@ let
>      '';
>    };
>  in
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage (finalAttrs: {

Why the finalAttrs? Its not used anywhere from what i can see.
