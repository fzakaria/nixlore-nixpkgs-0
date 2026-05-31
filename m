From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghr-cli: init at 0.8.1
Date: Sun, 31 May 2026 14:08:31 +0000
Message-ID: <525169.rc3330334203@nixpkgs.nixlore.dev>
In-Reply-To: <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
References: <525169@nixpkgs.nixlore.dev> <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525169#discussion_r3330334203
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghr-cli/package.nix b/pkgs/by-name/gh/ghr-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    gitMinimal
> +  ];
> +
> +  meta = {
> +    description = "Fast terminal workspace for staying on top of GitHub";
> +    homepage = "https://catcoding.me/ghr/";

```suggestion
    homepage = "https://catcoding.me/ghr/";
    changelog = "https://github.com/chenyukang/ghr/releases/tag/${finalAttrs.src.tag}";
```
Nice addition
