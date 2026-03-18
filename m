From: "sheevy" <sheevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siomon: init at 0.2.1
Date: Wed, 18 Mar 2026 14:07:25 +0000
Message-ID: <499549.rc2953700077@nixpkgs.nixlore.dev>
In-Reply-To: <499549.rc2936859943@nixpkgs.nixlore.dev>
References: <499549@nixpkgs.nixlore.dev> <499549.rc2936859943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499549#discussion_r2953700077
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siomon/package.nix b/pkgs/by-name/si/siomon/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-OdMCY8/E+iKT4XCt4slgzhEefj3952vsc0X6L9mGXxU=";
> +  };
> +
> +  cargoHash = "sha256-qIdV2DxjuHbWXvMTUClz7CKqxXSmeF70C+flQTsuSIg=";
> +
> +  meta = {
> +    description = "A comprehensive Linux hardware information and real-time sensor monitoring tool. Single static binary, no runtime dependencies.";

Amended the description as suggested
