From: "mcuste" <mcuste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Sat, 11 Jul 2026 14:20:33 +0000
Message-ID: <432031.rc3564357883@nixpkgs.nixlore.dev>
In-Reply-To: <432031.rc3547408883@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.rc3547408883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r3564357883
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

As I mentioned on the [previous comment](https://github.com/NixOS/nixpkgs/pull/432031#discussion_r3564353323), `flyte` is a monorepo, and version 2.0.27 is for the main software, not the `flytectl`. 

Latest `flytectl` release was `0.9.8` [here](https://github.com/flyteorg/flyte/releases?q=flytectl&expanded=true#release-flytectl/v0.9.8). Updates this PR accordingly.

On `v2` release `flyte` dropped `flytectl`, but its still the official CLI for `v1` which some companies still use (like mine).
