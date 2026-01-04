From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud32: notify_push broken with sqlite
Date: Sun, 04 Jan 2026 05:47:09 +0000
Message-ID: <476262.c3707760241@nixpkgs.nixlore.dev>
In-Reply-To: <476262@nixpkgs.nixlore.dev>
References: <476262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476262#issuecomment-3707760241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> DATABASE_URL=sqlite:///var/lib/nextcloud/data/nextcloud.db

According to https://search.nixos.org/options?channel=unstable&show=services.nextcloud.datadir&query=Nextcloud*data the database should not be there. I use nextcloud with a postgres, so I cannot test this. Please open a PR which fixes the condition and uses the proper nextcloud variables to get the sqlite directory.
