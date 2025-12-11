From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ownserver: init at 0.7.1
Date: Thu, 11 Dec 2025 20:39:13 +0000
Message-ID: <469114.rc2611998321@nixpkgs.nixlore.dev>
In-Reply-To: <469114.rc2611236965@nixpkgs.nixlore.dev>
References: <469114@nixpkgs.nixlore.dev> <469114.rc2611236965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469114#discussion_r2611998321
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/ownserver/package.nix b/pkgs/by-name/ow/ownserver/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ownserver";
> +  version = "0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Kumassy";
> +    repo = "ownserver";
> +    rev = "v${finalAttrs.version}";

Done
