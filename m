From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotip: init at 0.5.0
Date: Mon, 06 Oct 2025 17:59:35 +0000
Message-ID: <443819.rc2407732740@nixpkgs.nixlore.dev>
In-Reply-To: <443819.patch.d2258b5c66a9@nixpkgs.nixlore.dev>
References: <443819@nixpkgs.nixlore.dev> <443819.patch.d2258b5c66a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443819#discussion_r2407732740
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotip/package.nix b/pkgs/by-name/go/gotip/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "gotip";
> +  version = "0.5.0";

Upstream's been updated since the PR was made, newest seems to be 0.6.0
