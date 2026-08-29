From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 29 Aug 2026 18:06:18 +0000
Message-ID: <556271.rc3887289499@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3887289499
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -375,6 +375,8 @@ Use a pinned version of pnpm (for example `pnpm_9` or `pnpm_10`) to increase rep
>  
>  In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `finalAttrs.patches` to the function as well (i.e., `inherit (finalAttrs) patches`).
>  
> +#### pnpmConfigHook {#javascript-pnpm-pnpmConfigHook}
> +
>  `pnpmConfigHook` supports adding additional `pnpm install` flags via `pnpmInstallFlags` which can be set to a Nix string array:

```suggestion
`pnpmConfigHook` supports adding additional `pnpm install` flags via `pnpmInstallFlags`:
```

You're about to show them it's an array of strings.

(Also, be careful of having Claude write your documentation. It's not particularly good.)
