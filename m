From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Sat, 09 Aug 2025 01:26:37 +0000
Message-ID: <432031.rc2264182104@nixpkgs.nixlore.dev>
In-Reply-To: <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r2264182104
X-GitHub-Login: yzhou216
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

Bump to [1.16.0-b4](https://github.com/flyteorg/flyte/releases/tag/v1.16.0-b4)
