From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] linux/hardened/patches: Hardened Linux kernel updates 2025-11-06
Date: Thu, 06 Nov 2025 02:16:15 +0000
Message-ID: <458993.c3494551695@nixpkgs.nixlore.dev>
In-Reply-To: <458993@nixpkgs.nixlore.dev>
References: <458993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458993#issuecomment-3494551695
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, running with `COMMIT=1 ./update.py` will generate a commit per hardened kernel update automatically.

Latest should be merged to the main branch/unstable first and then cherry-picked as documented on https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes (also added to the title `[25.05]` as per that same documentation)

Versions that have been dropped from the main branch can be commited directly similar to the previous update
