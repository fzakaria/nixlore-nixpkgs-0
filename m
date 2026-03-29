From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: exclude links/ from checkedAt cleanup
Date: Sun, 29 Mar 2026 10:40:41 +0000
Message-ID: <501300.c4149883044@nixpkgs.nixlore.dev>
In-Reply-To: <501300@nixpkgs.nixlore.dev>
References: <501300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501300#issuecomment-4149883044
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `vencord.pnpmDeps` as an example, there is a metadata file at `v10/https+++codeload.github.com+mattdesl+gifenc+tar.gz+64842fca317b112a8590f8fef2bf3825da8f6fe3/integrity-not-built.json` that contains `checkedAt` and causes non-determinism.

So perhaps we should just exclude `links/` instead?
