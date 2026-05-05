From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] net-news-wire: 6.2 -> 7.0.5
Date: Tue, 05 May 2026 08:44:00 +0000
Message-ID: <485395.rc3187092444@nixpkgs.nixlore.dev>
In-Reply-To: <485395.r4226488713@nixpkgs.nixlore.dev>
References: <485395@nixpkgs.nixlore.dev> <485395.r4226488713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485395#discussion_r3187092444
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -375,6 +375,8 @@ Alongside many enhancements to NixOS modules and general system improvements, th
>  
>  - `programs.xonsh.package` now gets overridden internally with `extraPackages` to support `programs.xonsh.extraPackages`. See `programs.xonsh.extraPackages` for more details.
>  
> +- `net-news-wire` has been updated from 6.x to 7.x, which now requires macOS 15 (Sequoia) or newer. The previous version supported macOS 13 and newer.

Wrong release notes, this must go into 26.05 and into the nixpkgs release notes, not the NixOS release notes
