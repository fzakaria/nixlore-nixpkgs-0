From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang-package: init at 0.7.30
Date: Mon, 26 Oct 2026 14:29:39 +0000
Message-ID: <575767.rc4378417615@nixpkgs.nixlore.dev>
In-Reply-To: <575767.patch.3f84b30a69a3@nixpkgs.nixlore.dev>
References: <575767@nixpkgs.nixlore.dev> <575767.patch.3f84b30a69a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575767#discussion_r4378417615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flang-package/package.nix b/pkgs/by-name/fl/flang-package/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +      exit 1
> +    fi
> +
> +    cat > lists.flang <<'FLANG'
> +    модуль «Проба списков»
> +      использует «Lists»
> +
> +    тотальная функция «Три»

Does this has to be Russian?
