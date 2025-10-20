From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karing: init at 1.2.5.880
Date: Mon, 20 Oct 2025 13:52:49 +0000
Message-ID: <453818.rc2445092205@nixpkgs.nixlore.dev>
In-Reply-To: <453818.patch.325b39b5c4f4@nixpkgs.nixlore.dev>
References: <453818@nixpkgs.nixlore.dev> <453818.patch.325b39b5c4f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453818#discussion_r2445092205
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karing/package.nix b/pkgs/by-name/ka/karing/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "karing";
> +  version = "1.2.5.876";
> +
> +  src = fetchurl {
> +    url = "https://github.com/KaringX/karing/releases/download/v${finalAttrs.version}/karing_${finalAttrs.version}_linux_amd64.deb";
> +    hash = "sha256-RaY6BUsOrte+C7pjDaZsLR/38jIsDcJ41vgXiMnoWBg=";
> +  };

Could you build it from source instead of downloading a prebuild binary?
