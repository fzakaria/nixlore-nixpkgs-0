From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-array: init at 0.9.6
Date: Mon, 30 Mar 2026 02:13:13 +0000
Message-ID: <483067.rc3007192711@nixpkgs.nixlore.dev>
In-Reply-To: <483067.rc3005909382@nixpkgs.nixlore.dev>
References: <483067@nixpkgs.nixlore.dev> <483067.rc3005909382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483067#discussion_r3007192711
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-array/package.nix b/pkgs/by-name/fc/fcitx5-array/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fcitx5-array";
> +  version = "0.9.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "ray2501";
> +    repo = finalAttrs.pname;

Thank you :pray:
