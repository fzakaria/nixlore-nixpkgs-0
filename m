From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Wed, 08 Jul 2026 21:38:14 +0000
Message-ID: <432031.rc3547407174@nixpkgs.nixlore.dev>
In-Reply-To: <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r3547407174
X-GitHub-Login: FliegendeWurst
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

```suggestion
    changelog = "https://github.com/flyteorg/flyte/releases/tag/v${finalAttrs.version}";
```
