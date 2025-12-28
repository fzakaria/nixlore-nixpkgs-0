From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 23:27:09 +0000
Message-ID: <474601.rc2649990588@nixpkgs.nixlore.dev>
In-Reply-To: <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev> <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#discussion_r2649990588
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -93,7 +93,7 @@
>  
>  ### Deprecations {#sec-nixpkgs-release-26.05-lib-deprecations}
>  
> -- Create the first release note entry in this section!
> +- `mpv-unwrapped.scripts` and `mpv-unwrapped.wrapper` have been removed. Please use `mpv` and `mpvScripts` accordingly.

```suggestion
- `mpv-unwrapped.scripts` and `mpv-unwrapped.wrapper` have been removed. Please use `mpvScripts` and `mpv.override` accordingly.
```

i.e. use the same ordering within each sentence so it's clear that `mpv-unwrapped.scripts` matches with `mpvScripts` and `mpv-unwrapped.wrapper` matches with `mpv`.
