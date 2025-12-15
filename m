From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 08:39:03 +0000
Message-ID: <470684.rc2618479388@nixpkgs.nixlore.dev>
In-Reply-To: <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2618479388
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  fetchgit,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rtl-wmbus";
> +  version = "d2be82c";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning:
> the `version` attribute of a package must start with a digit.

I'm not sure how to proceed though.
