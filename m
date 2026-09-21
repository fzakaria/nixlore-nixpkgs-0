From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-conduit: default database backend to rocksdb on 27.05 or later
Date: Mon, 21 Sep 2026 13:32:52 +0000
Message-ID: <475068.c5761336449@nixpkgs.nixlore.dev>
In-Reply-To: <475068@nixpkgs.nixlore.dev>
References: <475068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475068#issuecomment-5761336449
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also avoid the whole `stateVersion` debacle by just unsetting the default completely & throwing an error when it's unset at eval time... that way, anyone who hasn't explicitly configured a database backend (whether it be rocksdb or sqlite) will get an error when trying to update.
