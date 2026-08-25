From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taws: init at 1.2.1
Date: Tue, 25 Aug 2026 23:33:51 +0000
Message-ID: <538434.rc3858403399@nixpkgs.nixlore.dev>
In-Reply-To: <538434.patch.94143794fa17@nixpkgs.nixlore.dev>
References: <538434@nixpkgs.nixlore.dev> <538434.patch.94143794fa17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538434#discussion_r3858403399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +        --fish <(${taws} completion fish) \
> +        --zsh <(${taws} completion zsh)
> +    '';
> +
> +  meta = {
> +    description = "Terminal-based AWS resource viewer and manager";
> +    homepage = "https://github.com/huseyinbabal/taws";
> +    changelog = "https://github.com/huseyinbabal/taws/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/huseyinbabal/taws/releases/tag/${finalAttrs.src.tag}";
```
