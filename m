From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] treewide: fix composer hashes that were broken by composer update
Date: Fri, 17 Oct 2025 14:08:43 +0000
Message-ID: <452933.rc2440165649@nixpkgs.nixlore.dev>
In-Reply-To: <452933.patch.48bc243a6338@nixpkgs.nixlore.dev>
References: <452933@nixpkgs.nixlore.dev> <452933.patch.48bc243a6338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452933#discussion_r2440165649
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
> @@ -214,6 +214,12 @@ code, while others choose not to.
>  
>  In Nix, there are multiple approaches to building a Composer-based project.
>  
> +::: {.warning}
> +`buildComposerProject2` has a [known bug](https://github.com/NixOS/nixpkgs/issues/451395)
> +where the `vendorHash` changes every a Composer release happens that changes the

```suggestion
where the `vendorHash` changes every time a Composer release happens that changes the
```
