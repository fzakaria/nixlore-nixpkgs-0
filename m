From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unocss-language-server: init at 0.1.8
Date: Wed, 14 Jan 2026 09:42:10 +0000
Message-ID: <479027.rc2689702417@nixpkgs.nixlore.dev>
In-Reply-To: <479027.patch.9d82d8bd2d51@nixpkgs.nixlore.dev>
References: <479027@nixpkgs.nixlore.dev> <479027.patch.9d82d8bd2d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479027#discussion_r2689702417
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unocss-language-server/package.nix b/pkgs/by-name/un/unocss-language-server/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = "unocss-language-server";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rRi9JvjljvjBbY6UsH2YzAQcp+Z+MqxK7hhDNkpEANw=";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 1;

did you try fetcherVersion = 3? lower values are mostly for backward compatibility
