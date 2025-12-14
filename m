From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] istat-menus: 7.10.4 -> 7.20
Date: Sun, 14 Dec 2025 13:17:43 +0000
Message-ID: <470610.c3650993374@nixpkgs.nixlore.dev>
In-Reply-To: <470610@nixpkgs.nixlore.dev>
References: <470610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470610#issuecomment-3650993374
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757

Build and functionality (version & correct stats visibility in menu bar) tested on:

**1. darwin-aarch64:**
https://github.com/user-attachments/assets/72999633-37c9-400c-87d1-5d68ecd6f123

**2. darwin-x64:**
https://github.com/user-attachments/assets/d316df2d-4587-46e8-9617-d17980d5683e

Could we fix this erroneous older description in `release-25.05`?
> "iStat Menus is set of nine separate and highly configurable menu items that let you know exactly what's going on inside your Mac"

Current, correct version is:

"Set of nine separate and highly configurable menu items that let you know exactly what's going on inside your Mac"

I haven't yet looked up the protocol for backports but the maintainers list is also outdated (`iedame` was removed)
