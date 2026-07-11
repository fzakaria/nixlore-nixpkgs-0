From: "mcuste" <mcuste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Sat, 11 Jul 2026 14:18:14 +0000
Message-ID: <432031.rc3564353323@nixpkgs.nixlore.dev>
In-Reply-To: <432031.rc3547407174@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.rc3547407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r3564353323
X-GitHub-Login: mcuste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    version = "v${finalAttrs.src.version}";
> +  };
> +
> +  meta = {
> +    description = "Command-line interface for Flyte, a cloud-native workflow orchestration platform";
> +    downloadPage = "https://github.com/flyteorg/flyte";
> +    homepage = "https://flyte.org/";
> +    changelog = "https://github.com/flyteorg/flyte/releases/tag/flytectl%2Fv${finalAttrs.version}";

Since its been almost a year, I forgot about the details and applied the changes, but reverted back 😄 

https://github.com/flyteorg/flyte is a monorepo, so they release multiple things, where flytectl is separate release as you can see here: https://github.com/flyteorg/flyte/releases?q=flytectl&expanded=true#release-flytectl/v0.9.8
