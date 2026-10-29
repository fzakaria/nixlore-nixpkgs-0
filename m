From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actionlint: switch to maintained fork, 1.7.12 -> 1.17.0, add maintainer
Date: Thu, 29 Oct 2026 12:49:07 +0000
Message-ID: <580257.rc4412497453@nixpkgs.nixlore.dev>
In-Reply-To: <580257.patch.f17de54389f0@nixpkgs.nixlore.dev>
References: <580257@nixpkgs.nixlore.dev> <580257.patch.f17de54389f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580257#discussion_r4412497453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
> @@ -45,15 +47,15 @@ buildGoModule (finalAttrs: {
> [...]
>    ];
>  
>    meta = {
> -    homepage = "https://rhysd.github.io/actionlint/";
> +    homepage = "https://actionlint.kjanat.dev/";
>      description = "Static checker for GitHub Actions workflow files";
> -    changelog = "https://github.com/rhysd/actionlint/raw/v${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/kjanat/actionlint/blob/HEAD/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/kjanat/actionlint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```
