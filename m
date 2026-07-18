From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Sat, 18 Jul 2026 16:38:13 +0000
Message-ID: <479404.rc3608754195@nixpkgs.nixlore.dev>
In-Reply-To: <479404.rc3506412478@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.rc3506412478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r3608754195
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pkg-config,
> +  python3,
> +  python3Packages,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "openarc";
> +  version = "1.3.0";
> +

Thank you, done. This uncovered a bug where `openssl` was required for tests under the hood but wasn't included.
