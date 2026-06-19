From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Fri, 19 Jun 2026 11:08:52 +0000
Message-ID: <532943.c4750965056@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4750965056
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failing packages relied on the filesystem backend that is now refused by default by mlflow>= 3.13.

Are they just changing defaults, or do they have plans to deprecate and remove  `MLFLOW_ALLOW_FILE_STORE`?

Just wondering if we should be notifying affected maintainers, opening a tracking issue and/or leaving FIXME comments?
