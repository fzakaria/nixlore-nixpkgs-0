From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: fix setup script to add allow and block lists
Date: Tue, 19 May 2026 23:09:02 +0000
Message-ID: <501100.c4492872023@nixpkgs.nixlore.dev>
In-Reply-To: <501100@nixpkgs.nixlore.dev>
References: <501100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501100#issuecomment-4492872023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now get this error, anyone has an idea how to fix that?


```
pihole-ftl-setup-start[1369081]: Error: {
pihole-ftl-setup-start[1369081]:   "key": "database_error",
pihole-ftl-setup-start[1369081]:   "message": "Could not add to gravity database",
pihole-ftl-setup-start[1369081]:   "hint": "UNIQUE constraint failed: adlist.address, adlist.type"
pihole-ftl-setup-start[1369081]: }
```
