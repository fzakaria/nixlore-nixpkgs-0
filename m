From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 30.0.14 -> 30.0.15, 31.0.8 -> 31.0.9
Date: Sat, 13 Sep 2025 16:35:02 +0000
Message-ID: <442416.rc2346826390@nixpkgs.nixlore.dev>
In-Reply-To: <442416.rc2346019604@nixpkgs.nixlore.dev>
References: <442416@nixpkgs.nixlore.dev> <442416.rc2346019604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442416#discussion_r2346826390
X-GitHub-Login: Ma27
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

```
"translations": {
      "en": {
        "name": "Group folders",
        "summary": "Admin configured folders shared with everyone in a group",
        "description": "Admin configured folders shared with everyone in a group.\n\nFolders can be configured from *Group folders* in the admin settings.\n\nAfter a folder is created, the admin can give access to the folder to one or more groups, control their write/sharing permissions and assign a quota for the folder."
      }
    },
```

This is what we get from https://apps.nextcloud.com//api/v1/platform/30.0.15/apps.json. So I'd argue it behaves as expected here.
