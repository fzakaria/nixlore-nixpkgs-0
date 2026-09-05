From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt-atlantis-config: init at 1.21.1
Date: Sat, 05 Sep 2026 08:00:34 +0000
Message-ID: <558871.rc3939940611@nixpkgs.nixlore.dev>
In-Reply-To: <558871.patch.1927f3df2052@nixpkgs.nixlore.dev>
References: <558871@nixpkgs.nixlore.dev> <558871.patch.1927f3df2052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558871#discussion_r3939940611
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "1.21.1";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "transcend-io";
> +    repo = "terragrunt-atlantis-config";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
