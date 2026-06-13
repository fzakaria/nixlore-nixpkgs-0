From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: remove discontinued package
Date: Sat, 13 Jun 2026 02:23:57 +0000
Message-ID: <530186.rc3407188479@nixpkgs.nixlore.dev>
In-Reply-To: <530186@nixpkgs.nixlore.dev>
References: <530186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530186#discussion_r3407188479
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -17,6 +17,10 @@
> 
>  - `libgdata` has been removed, as it was archived upstream and relied on the insecure libsoup 2.4.
> 
> +- `nexusmods-app` has been removed, as it was archived upstream during an early stage of development and no longer receives updates.
> +  It is recommended to switch to an actively maintained mod manager.
> +  Users who still require NexusMods.App can find a community-maintained package at: <https://github.com/MattSturgeon/nma-nix>

This release note also seems to conflict with https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3253341917 (as do many of the other release notes in this file)
