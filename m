From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arf: init at 0.5.2
Date: Fri, 18 Sep 2026 15:58:35 +0000
Message-ID: <564616.rc4048393560@nixpkgs.nixlore.dev>
In-Reply-To: <564616.patch.97750273c2e0@nixpkgs.nixlore.dev>
References: <564616@nixpkgs.nixlore.dev> <564616.patch.97750273c2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564616#discussion_r4048393560
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  writableTmpDirAsHomeHook,
> +  air-formatter,
> +  rWrapper,
> +  rPackages,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage {

Use the finalAttrs: pattern, here and at `rev = ...`
