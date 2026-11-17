From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrig: init at 0.7.16
Date: Tue, 17 Nov 2026 16:17:33 +0000
Message-ID: <589554.rc4602389068@nixpkgs.nixlore.dev>
In-Reply-To: <589554.patch.efcf7ce2b3dd@nixpkgs.nixlore.dev>
References: <589554@nixpkgs.nixlore.dev> <589554.patch.efcf7ce2b3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589554#discussion_r4602389068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrig/package.nix b/pkgs/by-name/op/openrig/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +buildNpmPackage (finalAttrs: {
> +  pname = "openrig";
> +  version = "0.7.16";
> +
> +  nodejs = nodejs_22;

From the linter:

- Attribute `openrig` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/op/openrig/package.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
