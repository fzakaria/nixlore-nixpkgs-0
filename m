From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-libvirt-exporter: refactor
Date: Sun, 29 Mar 2026 12:26:34 +0000
Message-ID: <478425.rc3006148786@nixpkgs.nixlore.dev>
In-Reply-To: <478425.patch.42b7af82a5c9@nixpkgs.nixlore.dev>
References: <478425@nixpkgs.nixlore.dev> <478425.patch.42b7af82a5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478425#discussion_r3006148786
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -10,21 +10,17 @@
> [...]
>      mkDefault
>      mkEnableOption
>      mkIf
>      mkMerge
>      mkOption
> -    optional
>      types
> -    mkOptionDefault

This cleanup diff hunk should come in a separate commit.
