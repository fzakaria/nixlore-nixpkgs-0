From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: nightly-2026-11-09-9e85de7 -> 0.1.0
Date: Wed, 02 Dec 2026 15:18:14 +0000
Message-ID: <594190.c7350094342@nixpkgs.nixlore.dev>
In-Reply-To: <594190@nixpkgs.nixlore.dev>
References: <594190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594190#issuecomment-7350094342
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes indeed, I always do some manual trimming for stuff we don't need.
> 
> Can we make this programmatic, or accept the unnecessary deps? Manually doing it, in an undocumented way, doesn't help others contribute and doesn't help us automate this with an update script.

Wouldn't block this PR because of this, but ideally we should just use the `zig.fetchDeps` function here like in other packages
