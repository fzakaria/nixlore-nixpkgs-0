From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepseek-harness: init at 0.1.0-rc.5
Date: Fri, 14 Aug 2026 20:52:39 +0000
Message-ID: <552467.rc3787091313@nixpkgs.nixlore.dev>
In-Reply-To: <552467.patch.83a1945a698b@nixpkgs.nixlore.dev>
References: <552467@nixpkgs.nixlore.dev> <552467.patch.83a1945a698b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467#discussion_r3787091313
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
> @@ -0,0 +1,582 @@
> [...]
> +  runtimeNode = nodejs-slim_24;
> +  pnpm = pnpm_11.override { nodejs-slim = runtimeNode; };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "deepseek-harness";
> +
> +  # rc.5 is pinned because rc.6 was published without matching public source and lockfile.
> +  version = "0.1.0-rc.5";

Because this package is being built from a specific commit, please use the associated versioning scheme (see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning) for details).
