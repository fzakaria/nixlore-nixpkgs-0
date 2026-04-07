From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Tue, 07 Apr 2026 23:18:30 +0000
Message-ID: <495731.rc3048363988@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3048363988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,453 @@
> [...]
> +          catUpdate = mkEnableOption "Use this option to update your categories or switch between them.";
> +          tagUpdate = mkEnableOption "Use this if you would like to update your tags and/or set seed goals/limit upload speed by tag.";
> +          remUnregistered = mkEnableOption "Use this if you would like to remove unregistered torrents.";
> +          tagTrackerError = mkEnableOption "Use this if you would like to tag torrents that do not have a working tracker.";
> +          remOrphaned = mkEnableOption "Use this if you would like to remove orphaned files from your 'root_dir' directory that are not referenced by any torrents.";
> +          tagNoHardLinks = mkEnableOption "Use this to tag torrents where the largest file does not have any hardlinks associated with any of the files outside of your qbit-manage root directory.";
> +          shareLimits = mkEnableOption "Control how torrent share limits are set depending on the priority of your grouping.";
> +          skipCleanup = mkEnableOption "Use this to skip emptying the recycle Bin folder and Orphaned directory.";

It must be clear what true and false means.
