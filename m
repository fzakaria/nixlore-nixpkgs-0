From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.18.0 -> 7.21.0
Date: Tue, 03 Feb 2026 12:27:34 +0000
Message-ID: <483728.rc2758827048@nixpkgs.nixlore.dev>
In-Reply-To: <483728.patch.f88494e53da0@nixpkgs.nixlore.dev>
References: <483728@nixpkgs.nixlore.dev> <483728.patch.f88494e53da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483728#discussion_r2758827048
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
> @@ -21,10 +21,10 @@ let
> [...]
>        repo = "openapi-generator";
>        tag = "v${version}";
> -      hash = "sha256-D7F4fbgXqUMH0ZOsnGtB3gVWmans0MPdD7ix6ImXsfA=";
> +      hash = "sha256-16fkBz2TndueBzYq0pLxhxFxxZfF9WsmxQjKzeiqZcU=";
>      };
>  
> -    mvnHash = "sha256-17siKb+TIYAuY1p7+1mcc3QY+Rfnsoy+CJiWT5LFM0w=";
> +    mvnHash = "sha256-jECb8CTszK66ummdBhgngtuXDtXAT8qygz+k8uhwVyQ=";

```suggestion
    mvnHash = "sha256-FlvP8Lx6J74iJCd8xe8JEzE4U6Q9BtZUMLz+BeuPOVE=";
```

I get a different `mvnHash` when building today.
