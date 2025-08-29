From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.3.5 -> 2.4.1
Date: Fri, 29 Aug 2025 20:58:09 +0000
Message-ID: <438004.c3238259896@nixpkgs.nixlore.dev>
In-Reply-To: <438004@nixpkgs.nixlore.dev>
References: <438004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438004#issuecomment-3238259896
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nitrokey` already has that dependency, so it should be available transitively and seeing how `nitrokey-app2` builds and runs fine, not sure if we actually need it here as well

Never rely on transitive dependencies, `nitrokey` can drop that dependency any day and break this package. Instead of cherry-picking dependencies taking into consideration whether they are transitively propagated, it's always easier to just copy whatever is defined in upstream `pyproject.toml` from an ease of maintenance perspective.
