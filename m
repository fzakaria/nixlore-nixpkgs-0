From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: disable python3 and ruby providers by default
Date: Thu, 19 Feb 2026 18:49:11 +0000
Message-ID: <492131.rc2829576311@nixpkgs.nixlore.dev>
In-Reply-To: <492131.patch.9c3d86523e1a@nixpkgs.nixlore.dev>
References: <492131@nixpkgs.nixlore.dev> <492131.patch.9c3d86523e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492131#discussion_r2829576311
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -201,6 +201,7 @@
>  
>  - `mold` is now wrapped by default.
>  
> +- `neovim` now disables by default the `python3` and `ruby` providers, unused by most users and reducing closure size from 365MiB to 240MiB.

issue: The `neovim.section.md` documentation doesn't provide detailed info on how to set the providers.
It just says:

> `neovim` is a wrapper around Neovim with some extra configuration, for
instance, to set the various language providers like Python.

Users who are affected by this may see this release note, but will have to search the nixpkgs sources to figure out how to enable the providers.

suggestion: Add a short section to `neovim.section.md` explaining how to enable providers.
