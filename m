From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions-languageserver: init at 0.3.61
Date: Wed, 26 Aug 2026 12:19:40 +0000
Message-ID: <556714.rc3862627703@nixpkgs.nixlore.dev>
In-Reply-To: <556714.patch.3fbc88d43afd@nixpkgs.nixlore.dev>
References: <556714@nixpkgs.nixlore.dev> <556714.patch.3fbc88d43afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556714#discussion_r3862627703
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actions-languageserver/package.nix b/pkgs/by-name/ac/actions-languageserver/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  pname = "actions-languageserver";
> +  version = "0.3.61";
> +
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/@actions/languageserver/-/languageserver-${finalAttrs.version}.tgz";
> +    hash = "sha256-0VJyUGTGT4YtpRWM1jDUxnlz7ftYvauqRAVP/vA7nQM=";
> +  };

Why not fetch from https://github.com/actions/languageservices and also use the `package-lock.json` there?
