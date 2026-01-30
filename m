From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxdraw: init at 0.2.0
Date: Fri, 30 Jan 2026 20:23:42 +0000
Message-ID: <483951.rc2747874256@nixpkgs.nixlore.dev>
In-Reply-To: <483951.patch.8546851bc2f8@nixpkgs.nixlore.dev>
References: <483951@nixpkgs.nixlore.dev> <483951.patch.8546851bc2f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483951#discussion_r2747874256
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxdraw/package.nix b/pkgs/by-name/ox/oxdraw/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (
> +  finalAttrs:
> +
> +  let
> +    frontend = buildNpmPackage {

I think it's more common to move the `let in` outside of the `buildRustPackage` function, but I don't think there is a standard, so either options are fine :)
