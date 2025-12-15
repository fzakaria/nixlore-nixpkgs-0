From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: move lib-tests into regular nixpkgs tests attrs set
Date: Mon, 15 Dec 2025 21:39:36 +0000
Message-ID: <471130.c3657720065@nixpkgs.nixlore.dev>
In-Reply-To: <471130@nixpkgs.nixlore.dev>
References: <471130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471130#issuecomment-3657720065
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can see at a first glance, changes to `maintainer-list.nix`, `team-list.nix` and `lib` itself and some package dependencies of the test itself, like `nix`, `jq` and `bc`, would cause a rebuild. The rebuild count seen here comes from the ci not knowing of this drv before.
