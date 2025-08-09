From: "mcuste" <mcuste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Sat, 09 Aug 2025 06:02:31 +0000
Message-ID: <432031.rc2264541575@nixpkgs.nixlore.dev>
In-Reply-To: <432031.rc2264182104@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.rc2264182104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r2264541575
X-GitHub-Login: mcuste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  installShellFiles,
> +  stdenv,
> +  testers,
> +  flytectl,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "flytectl";
> +  version = "0.9.5";

Yes, they use a monorepo, and `flytectl` is versioned differently. See [here](https://github.com/flyteorg/flyte/releases/tag/flytectl%2Fv0.9.5) for the latest release of the `flytectl`.
