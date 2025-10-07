From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 12:51:02 +0000
Message-ID: <432957.rc2410526008@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.179ca9859eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410526008
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> [...]
> +
> +-   `manifest` (default: `""`):
> +    The manifest file (if any).
> +    A symlink `$out/manifest` will be created to it.
> +
> +-   `pathsToLink` (default: `[ "/" ]`):
> +    The paths (relative to each element of `paths`) that we want to symlink (e.g., `["/bin"]`).
> +    Any file not inside any of the directories in the list is not symlinked.

```suggestion
    Any file outside the directories in this list won't be symlinked into the produced environment.
```
