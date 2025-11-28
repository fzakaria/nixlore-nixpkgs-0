From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 18:56:30 +0000
Message-ID: <465533.c3590143150@nixpkgs.nixlore.dev>
In-Reply-To: <465533@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#issuecomment-3590143150
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it the same case with the regular neo4j package?

Yep, have a look at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/neo4j.nix#L677
Although we can't just use that module in its current state since Neo4j 4 and 5 use different keys in their config files.
