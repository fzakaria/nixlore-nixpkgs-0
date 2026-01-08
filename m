From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: deprecate reloading or restarting units from the activation script
Date: Thu, 08 Jan 2026 21:11:12 +0000
Message-ID: <473367.rc2673919496@nixpkgs.nixlore.dev>
In-Reply-To: <473367.patch.2e27234c8719@nixpkgs.nixlore.dev>
References: <473367@nixpkgs.nixlore.dev> <473367.patch.2e27234c8719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473367#discussion_r2673919496
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -16,6 +16,8 @@
>  - `kanata` now requires `karabiner-dk` version 6.0+ or later.
>    The package has been updated to use the new `karabiner-dk` package and the `darwinDriver` output stays at the version defined in the package.
>  
> +- Reloading or restarting systemd units from the NixOS activation script is deprecated, and will be removed in NixOS 26.11. This deprecation is part of a bigger effort to deprecate activation scripts altogether, which will take place over several releases. There are no in-tree usages of the now-deprecated reload/restart functionality.

This deadline makes sense to me. I'd say it's even a little too conservative for me ^^
