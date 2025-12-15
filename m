From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Mon, 15 Dec 2025 11:04:28 +0000
Message-ID: <466331.c3655038776@nixpkgs.nixlore.dev>
In-Reply-To: <466331@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#issuecomment-3655038776
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to create it manually then or can the bot retriggered by re-adding the label here then?

You can do either. Removing & re-adding the label _will_ trigger the bot again. _Sometimes_ it's neater to create a single backport PR that cherry-picks all relevant commits from the respective `master` PRs.
