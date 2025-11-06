From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy: init at 1.68.0
Date: Thu, 06 Nov 2025 05:38:31 +0000
Message-ID: <455938.rc2497522678@nixpkgs.nixlore.dev>
In-Reply-To: <455938@nixpkgs.nixlore.dev>
References: <455938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455938#discussion_r2497522678
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +      set -eou pipefail
> +      version=$(nix eval --raw --file . smithy.version)
> +      nix-update smithy
> +      latestVersion=$(nix eval --raw --file . smithy.version)
> +      if [[ "$latestVersion" == "$version" ]]; then
> +        exit 0
> +      fi
> +      update-source-version smithy $latestVersion --source-key=src_repo --ignore-same-version

```suggestion
```
