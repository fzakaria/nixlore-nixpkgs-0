From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Fri, 04 Dec 2026 11:37:09 +0000
Message-ID: <432725.rc4799269505@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4799269505
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nix-update-script,
> +  ruby,
> +  stdenv,
> +  testers,
> +  versionCheckHook,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;

Here too, the `__structuredAttrs` argument is not that important to be put up first. `pname` & `version` are much more important. Put `__structuredAttrs` near `strictDeps`.
