From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: disable python3 and ruby providers by default
Date: Thu, 19 Feb 2026 16:29:03 +0000
Message-ID: <492131.rc2828850117@nixpkgs.nixlore.dev>
In-Reply-To: <492131.rc2828833929@nixpkgs.nixlore.dev>
References: <492131@nixpkgs.nixlore.dev> <492131.rc2828833929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492131#discussion_r2828850117
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -201,6 +201,7 @@
>  
>  - `mold` is now wrapped by default.
>  
> +- `neovim` now disables by default the `python3` provider, unused by most users and reducing closure size from 350 to 240MiB.

I fixed the 350 into 365MiB xD. Standalone is implicit ofc.
