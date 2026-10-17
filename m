From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr: 2.87.01 -> 3.06.00
Date: Sat, 17 Oct 2026 00:53:41 +0000
Message-ID: <572724.rc4300582450@nixpkgs.nixlore.dev>
In-Reply-To: <572724.patch.99b149ccd7b4@nixpkgs.nixlore.dev>
References: <572724@nixpkgs.nixlore.dev> <572724.patch.99b149ccd7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572724#discussion_r4300582450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -390,6 +390,8 @@
>  - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
>    notes](https://docs.temporal.io/self-hosted-guide/upgrade-server) before upgrading between versions.
>  
> +- The `tdarr-server`, `tdarr-node` and `tdarrPackages` package attributes have been replaced by `tdarr.server` and `tdarr.node`. The old names still work as deprecated aliases.

This goes into the first rename commit
