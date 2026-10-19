From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [staging-26.05] poppler: 26.06.0 -> 26.10.0
Date: Mon, 19 Oct 2026 16:06:18 +0000
Message-ID: <569531.c6271602705@nixpkgs.nixlore.dev>
In-Reply-To: <569531@nixpkgs.nixlore.dev>
References: <569531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569531#issuecomment-6271602705
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nit: the gdal patch got merged upstream as [OSGeo/gdal@1dd02db](https://github.com/OSGeo/gdal/commit/1dd02db61ac8442ca8f252f0e44b93fd5772e204) so why not just `fetchpatch` it?

The patch didn't apply cleanly so I had to tweak it manually for it to work.



> I wanted to cherry-pick #573330 into here as well, but I'm not allowed, apparently. (perhaps your settings is different than for most people)

This feature is [only available to repositorys created by personal accounts](https://docs.github.com/en/pull-requests/how-tos/work-with-forks/allowing-changes-to-a-pull-request-branch-created-from-a-fork). My nixpkgs fork was created by a GitHub org so this isn't possible, sorry.
