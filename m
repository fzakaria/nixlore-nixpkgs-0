From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-switch: init at 5.3.0
Date: Tue, 14 Apr 2026 06:52:57 +0000
Message-ID: <508555.rc3077608933@nixpkgs.nixlore.dev>
In-Reply-To: <508555.patch.9cf19b255f3e@nixpkgs.nixlore.dev>
References: <508555@nixpkgs.nixlore.dev> <508555.patch.9cf19b255f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508555#discussion_r3077608933
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cc-switch";

I suggest naming the package `cc-switch-cli` to avoid confusion with the `cc-switch` GUI client.
