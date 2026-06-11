From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.172 -> 2.1.175
Date: Thu, 11 Jun 2026 17:38:36 +0000
Message-ID: <530748.rc3397928702@nixpkgs.nixlore.dev>
In-Reply-To: <530748.patch.08557f81ee06@nixpkgs.nixlore.dev>
References: <530748@nixpkgs.nixlore.dev> <530748.patch.08557f81ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530748#discussion_r3397928702
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Agentic coding tool that lives in your terminal, understands your codebase, and helps you code faster";
>      homepage = "https://github.com/anthropics/claude-code";
>      downloadPage = "https://claude.com/product/claude-code";
> -    changelog = "https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md";
> +    changelog = "https://github.com/anthropics/claude-code/v${finalAttrs.version}/main/CHANGELOG.md";

This link is broken now, did you mean this? 

```suggestion
    changelog = "https://github.com/anthropics/claude-code/blob/v${finalAttrs.version}/CHANGELOG.md";
```
