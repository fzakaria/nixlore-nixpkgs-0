From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-pup: init at 1.8.0
Date: Fri, 19 Jun 2026 20:55:56 +0000
Message-ID: <533338.rc3444534676@nixpkgs.nixlore.dev>
In-Reply-To: <533338.rc3444501142@nixpkgs.nixlore.dev>
References: <533338@nixpkgs.nixlore.dev> <533338.rc3444501142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533338#discussion_r3444534676
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "datadog-pup";
> +  version = "1.2.1";
> +
> +  __structuredAttrs = true;

Added, thank you.
