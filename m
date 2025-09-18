From: "mmkaram" <mmkaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma-language-server: init at 6.16.2
Date: Thu, 18 Sep 2025 19:52:47 +0000
Message-ID: <444038.rc2360959738@nixpkgs.nixlore.dev>
In-Reply-To: <444038.rc2360935937@nixpkgs.nixlore.dev>
References: <444038@nixpkgs.nixlore.dev> <444038.rc2360935937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444038#discussion_r2360959738
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-language-server/package-lock.json b/pkgs/by-name/pr/prisma-language-server/package-lock.json

~~Their lockfile is broken. [According to the matrix](https://matrix.to/#/!NhAsaYbbgmzHtXTPQJ:funklause.de/$ZiKhqM0WNNVxGVh1crveTPFnDmgaGAPont_w6qztM0k?via=nixos.org&via=matrix.org&via=nixos.dev) it is caused by an issue that has been known for years and it wouldn't build on my machine unless I recomputed with `npm install --package-lock-only`.~~

Just tried it again and it worked fine. Will amend. Not sure what happened when I tried it the first time...
