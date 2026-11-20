From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundthread: init at 0.4.0-beta
Date: Fri, 20 Nov 2026 16:35:19 +0000
Message-ID: <479100.rc4645021708@nixpkgs.nixlore.dev>
In-Reply-To: <479100.rc4615259355@nixpkgs.nixlore.dev>
References: <479100@nixpkgs.nixlore.dev> <479100.rc4615259355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479100#discussion_r4645021708
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundthread/package.nix b/pkgs/by-name/so/soundthread/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  godot,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "soundthread";
> +  version = "0.4.0-beta";
> +

Fixed
