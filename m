From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: add assistant
Date: Mon, 05 Oct 2026 07:52:49 +0000
Message-ID: <568349.c5990364263@nixpkgs.nixlore.dev>
In-Reply-To: <568349@nixpkgs.nixlore.dev>
References: <568349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568349#issuecomment-5990364263
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested this? Does this need additional packaging (like recognize or notify_push) or is it self-contained? Also has a merge-conflict.

It not had tested my PR but i already use it on my server build like this

```nix
    extraApps = {
        [....]
        assistant = pkgs.fetchNextcloudApp {
          url = "https://github.com/nextcloud-releases/assistant/releases/download/v3.5.0/assistant-v3.5.0.tar.gz";
          hash = "sha256-9LBikhcnYtMiy1zHHxFTPe5ekxDny3f8DnStqYFsq4k=";
          license = "agpl3Only";
        };
    };
```



The conflicts is solved
