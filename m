From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warmup-s3-archives: init at 1.0.0
Date: Sun, 22 Feb 2026 16:55:09 +0000
Message-ID: <492973.rc2838254413@nixpkgs.nixlore.dev>
In-Reply-To: <492973.patch.e70b3fd99c31@nixpkgs.nixlore.dev>
References: <492973@nixpkgs.nixlore.dev> <492973.patch.e70b3fd99c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492973#discussion_r2838254413
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warmup-s3-archives/package.nix b/pkgs/by-name/wa/warmup-s3-archives/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-H4WTtxST0AFeIMh0tDgTUwRaQcR4UDGDqX6EV3G1uAg=";
> +  };
> +
> +  cargoHash = "sha256-cPjjSYDsMsZO3Wj9wbAhSACbJGDINrE70cj+Lj4QYQE=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Add a "changelog" attribute pointing at "https://gitlab.com/philipmw/warmup-s3-archives/-/releases/v${finalAttrs.version}"
