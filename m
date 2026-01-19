From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] which: fix musl build
Date: Mon, 19 Jan 2026 07:40:17 +0000
Message-ID: <481556.c3766900570@nixpkgs.nixlore.dev>
In-Reply-To: <481556@nixpkgs.nixlore.dev>
References: <481556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481556#issuecomment-3766900570
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, cool, those extremely confusing github actions failures are because staging already carries this patch.

screw this bullshit `staging` idiom, seriously. no, _actually_,  _we should not have a staging branch_. if rebuilds are a concern, we can populate the cache from each PR _before_ merging it. we can probably build that into the merge queue even.
