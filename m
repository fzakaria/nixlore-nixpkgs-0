From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 30.0.14 -> 30.0.15, 31.0.8 -> 31.0.9
Date: Sat, 13 Sep 2025 07:44:26 +0000
Message-ID: <442416.rc2346019604@nixpkgs.nixlore.dev>
In-Reply-To: <442416.patch.4a86c1d2f1b5@nixpkgs.nixlore.dev>
References: <442416@nixpkgs.nixlore.dev> <442416.patch.4a86c1d2f1b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442416#discussion_r2346019604
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/31.json b/pkgs/servers/nextcloud/packages/31.json
> @@ -153,7 +153,7 @@
>      "hash": "sha256-0z6zxuBNvEhPAtCUUDtb0BOMSS+xT/rN7H2PQQ/BLPE=",
>      "url": "https://github.com/nextcloud-releases/groupfolders/releases/download/v19.1.3/groupfolders-v19.1.3.tar.gz",
>      "version": "19.1.3",
> -    "description": "Admin configured folders shared with everyone in a team.\n\nFolders can be configured from *Team folders* in the admin settings.\n\nAfter a folder is created, the admin can give access to the folder to one or more teams, control their write/sharing permissions and assign a quota for the folder.",
> +    "description": "Admin configured folders shared with everyone in a group.\n\nFolders can be configured from *Group folders* in the admin settings.\n\nAfter a folder is created, the admin can give access to the folder to one or more groups, control their write/sharing permissions and assign a quota for the folder.",

This change looks weird, when you download the release you can see that `team` is correct. For 30.json there is the same change, but there it is correct as in 30 it is still called `group`.
Is there maybe some caching going wrong or the two versions are interfering and their order matters?
