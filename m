From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 14:52:53 +0000
Message-ID: <461699.rc2988792849@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.109cf1642f65@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.109cf1642f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988792849
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -174,6 +174,36 @@
>  
>  - `mpv-unwrapped.scripts` and `mpv-unwrapped.wrapper` have been removed. Please use `mpvScripts` and `mpv.override` accordingly.
>  
> +- `cataclysmDDA` has been renamed to `cataclysmPackages`.
> +
> +- `cataclysmDDA.stable` has been renamed to `catclysm.dark-days-ahead`.

```suggestion
- `cataclysmDDA.stable` has been renamed to `cataclysmPackages.dark-days-ahead`.
```
