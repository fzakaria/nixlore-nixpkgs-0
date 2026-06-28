From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Sun, 28 Jun 2026 21:49:38 +0000
Message-ID: <536132.c4827498112@nixpkgs.nixlore.dev>
In-Reply-To: <536132@nixpkgs.nixlore.dev>
References: <536132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536132#issuecomment-4827498112
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a patch error on Darwin while running `nixpkgs-review`. Let me see if I can use something more modern in the patch statement.

UPDATE: `patchPhase` is finding the `.patch` file and checking whether the path exists. But since this patch was written to be applied in `postInstall`, it fails.
