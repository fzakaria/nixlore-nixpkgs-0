From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: --no-cache option is not working
Date: Thu, 12 Mar 2026 18:07:28 +0000
Message-ID: <475016.c4048885485@nixpkgs.nixlore.dev>
In-Reply-To: <475016@nixpkgs.nixlore.dev>
References: <475016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475016#issuecomment-4048885485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still do not understand why you would not want to use the cache of restic. It will be slower. If you want to clean it up, restic offers the --cleanup-cache flag.

https://restic.readthedocs.io/en/latest/manual_rest.html#caching
