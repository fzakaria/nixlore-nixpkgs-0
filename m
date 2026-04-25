From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: deprecate fetcherVersion = 1, schedule removal for 26.11
Date: Sat, 25 Apr 2026 08:42:47 +0000
Message-ID: <513215.rc3141718723@nixpkgs.nixlore.dev>
In-Reply-To: <513215.patch.6b6d15b8208b@nixpkgs.nixlore.dev>
References: <513215@nixpkgs.nixlore.dev> <513215.patch.6b6d15b8208b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513215#discussion_r3141718723
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -486,38 +486,27 @@ In this example, `prePnpmInstall` will be run by both `pnpmConfigHook` and by th
> [...]
> +
>  This variable ensures that we can make changes to the output of `fetchPnpmDeps` without breaking existing hashes.
>  Changes can include workarounds or bug fixes to existing PNPM issues.
>  
>  ##### Version history {#javascript-pnpm-fetcherVersion-versionHistory}
>  
> -- 1: Initial version, nothing special
> +- 1: Initial version, nothing special. **Deprecated; scheduled for removal in the 26.11 release.** A warning is emitted once 26.05 becomes the oldest supported release, so existing users see it well before the removal lands. New packages must not use this value.

```suggestion
- 1: Initial version, nothing special. **Deprecated; scheduled for removal in the 26.11 release.** New packages must not use this value.
```
