From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenspect: init at 1.0.2
Date: Mon, 20 Oct 2025 16:33:46 +0000
Message-ID: <453585.rc2445538968@nixpkgs.nixlore.dev>
In-Reply-To: <453585.patch.b2155863011a@nixpkgs.nixlore.dev>
References: <453585@nixpkgs.nixlore.dev> <453585.patch.b2155863011a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453585#discussion_r2445538968
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lenspect/package.nix b/pkgs/by-name/le/lenspect/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ninja,
> +  nix-update-script,
> +  pkg-config,
> +  python3Packages,
> +  wrapGAppsHook4,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

replace `rec` with `finalAttrs` or `let` ... `in`
