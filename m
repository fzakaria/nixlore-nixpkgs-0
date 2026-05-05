From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vm-curator: init at 0.4.7
Date: Tue, 05 May 2026 03:41:07 +0000
Message-ID: <490323.rc3185904842@nixpkgs.nixlore.dev>
In-Reply-To: <490323.patch.a92f7f067f94@nixpkgs.nixlore.dev>
References: <490323@nixpkgs.nixlore.dev> <490323.patch.a92f7f067f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490323#discussion_r3185904842
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vm-curator/package.nix b/pkgs/by-name/vm/vm-curator/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  udev,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;

Move this line below cargoHash to be consistent with other packages, also add strictDeps = true. See my other comment below
