From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud32: notify_push broken with sqlite
Date: Sun, 04 Jan 2026 05:37:42 +0000
Message-ID: <476262.c3707741859@nixpkgs.nixlore.dev>
In-Reply-To: <476262@nixpkgs.nixlore.dev>
References: <476262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476262#issuecomment-3707741859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that setting the DATABASE_URL via environment of the systemd service is also probably the better way.

We cannot load the DATABASE_PASSWORD env via Environment, so we cannot fully get rid of the script. 

> Configure nextcloud with sqlite

This is only recommended by upstream for local development, so you should probably switch to either postgres or mariadb.
