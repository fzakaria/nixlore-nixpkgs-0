From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: deprecate fetcherVersion = 1, schedule removal for 26.11
Date: Sat, 25 Apr 2026 08:42:23 +0000
Message-ID: <513215.rc3141718441@nixpkgs.nixlore.dev>
In-Reply-To: <513215.patch.6b6d15b8208b@nixpkgs.nixlore.dev>
References: <513215@nixpkgs.nixlore.dev> <513215.patch.6b6d15b8208b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513215#discussion_r3141718441
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -292,6 +292,11 @@
>  
>  - `fetchPnpmDeps` and `pnpmConfigHook` were added as top-level attributes, replacing the now deprecated `pnpm.fetchDeps` and `pnpm.configHook` attributes.
>  
> +- `fetchPnpmDeps`' `fetcherVersion = 1` is deprecated and scheduled for removal in the 26.11 release.
> +  A deprecation warning will start firing once 26.05 becomes the oldest supported release (approximately when 25.11 goes end-of-life).

```suggestion
  A deprecation warning has been added.
```
