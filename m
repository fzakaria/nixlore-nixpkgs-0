From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 05:25:58 +0000
Message-ID: <490792.rc2810717413@nixpkgs.nixlore.dev>
In-Reply-To: <490792.patch.02801b0c3aa6@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev> <490792.patch.02801b0c3aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#discussion_r2810717413
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nix-post-build-hook-queue.nix b/nixos/modules/services/development/nix-post-build-hook-queue.nix
> @@ -0,0 +1,196 @@
> [...]
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = "/run/secrets/ssh-priv-key";
> +      description = ''
> +        Path to a private SSH key file.
> +
> +        This is only relevant if
> +        <link linkend="opt-services.nix-post-build-hook-queue.uploadTo">uploadTo</link>

```suggestion
        `services.nix-post-build-hook-queue.uploadTo`
```
