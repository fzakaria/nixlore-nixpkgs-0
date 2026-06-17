From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/run0: switch to run0-sudo-shim
Date: Wed, 17 Jun 2026 13:01:53 +0000
Message-ID: <531696.rc3428303369@nixpkgs.nixlore.dev>
In-Reply-To: <531696.rc3415720336@nixpkgs.nixlore.dev>
References: <531696@nixpkgs.nixlore.dev> <531696.rc3415720336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531696#discussion_r3428303369
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -46,6 +46,8 @@
>  
>  - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
>  
> +- `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.

i don't have any strong oppinions in either direction. i just felt that having a toplevel option makes a bit more sense from a user standpoint.
