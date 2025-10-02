From: "Overloader6" <Overloader6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow-state: init at 1.0.3
Date: Thu, 02 Oct 2025 23:27:09 +0000
Message-ID: <448005.rc2400388313@nixpkgs.nixlore.dev>
In-Reply-To: <448005.rc2399956594@nixpkgs.nixlore.dev>
References: <448005@nixpkgs.nixlore.dev> <448005.rc2399956594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448005#discussion_r2400388313
X-GitHub-Login: Overloader6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage rec {

I copied this over from another  package, will look into finalAttrs and use it
