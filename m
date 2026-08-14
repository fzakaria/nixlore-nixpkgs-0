From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Missing `ps` in nextcloud-cron
Date: Fri, 14 Aug 2026 12:47:07 +0000
Message-ID: <547618.c5293448870@nixpkgs.nixlore.dev>
In-Reply-To: <547618@nixpkgs.nixlore.dev>
References: <547618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547618#issuecomment-5293448870
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Nextcloud 34, when I execute `...nextcloud-occ/bin/nextcloud-occ maintenance:repair --include-expensive`, I get this error:

```
- Repair steps for Memories
     - External table schema seems up to date
     - Recreated filecache trigger with: mysql
     - ERROR: proc_open failed: which ps
```

So for me, it seems to be the `memories` app.
