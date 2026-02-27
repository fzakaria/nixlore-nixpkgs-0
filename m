From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: disable python3 and ruby providers by default
Date: Fri, 27 Feb 2026 14:32:47 +0000
Message-ID: <492131.rc2864621775@nixpkgs.nixlore.dev>
In-Reply-To: <492131.rc2829576311@nixpkgs.nixlore.dev>
References: <492131@nixpkgs.nixlore.dev> <492131.rc2829576311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492131#discussion_r2864621775
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -201,6 +201,7 @@
>  
>  - `mold` is now wrapped by default.
>  
> +- `neovim` now disables by default the `python3` and `ruby` providers, unused by most users and reducing closure size from 365MiB to 240MiB.

arf I wanted to link the manual with instructions on how to restore old behavior. Will do in followup
