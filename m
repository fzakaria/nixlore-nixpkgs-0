From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulse-visualizer: init at 1.2.2
Date: Mon, 11 Aug 2025 10:03:51 +0000
Message-ID: <432723.rc2266221101@nixpkgs.nixlore.dev>
In-Reply-To: <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
References: <432723@nixpkgs.nixlore.dev> <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432723#discussion_r2266221101
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  libGL,
> +  yaml-cpp,
> +  libebur128,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pulse-visualizer";
> +  version = "1.0.1";

Please bump to upstream [1.1.0](https://github.com/Beacroxx/pulse-visualizer/releases/tag/v1.1.0).
