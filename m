From: "gwg313" <gwg313@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yatto: init at 0.18.1
Date: Mon, 29 Sep 2025 15:08:44 +0000
Message-ID: <447026.rc2388334377@nixpkgs.nixlore.dev>
In-Reply-To: <447026.rc2386988941@nixpkgs.nixlore.dev>
References: <447026@nixpkgs.nixlore.dev> <447026.rc2386988941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447026#discussion_r2388334377
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yatto/package.nix b/pkgs/by-name/ya/yatto/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "yatto";
> +  version = "0.18.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "handlebargh";
> +    repo = "yatto";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jrcaLfM4TdPO5bX6zp3pfo8GG8Aox0ifDj7Xeki9SlI=";

yes, looks like i forget to put the rev in when using prefetch
