From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: init at 0.0.22
Date: Sun, 05 Apr 2026 21:05:19 +0000
Message-ID: <506365.rc3037355162@nixpkgs.nixlore.dev>
In-Reply-To: <506365.rc3037336495@nixpkgs.nixlore.dev>
References: <506365@nixpkgs.nixlore.dev> <506365.rc3037336495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506365#discussion_r3037355162
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  cacert,
> +  git,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "openshell";
> +  version = "0.0.22";
> +  pyproject = true;

Sorry it’s a leftover when I switched from building the python wheel.
