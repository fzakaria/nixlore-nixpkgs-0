From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json where possible
Date: Wed, 10 Jun 2026 12:34:17 +0000
Message-ID: <524404.c4670228215@nixpkgs.nixlore.dev>
In-Reply-To: <524404@nixpkgs.nixlore.dev>
References: <524404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524404#issuecomment-4670228215
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, what we should do right now is revert this, and then we can add tests for the edge cases

I don't think you're actually disagreeing with me. I didn't comment on what should happen "right now"; whether this should or shouldn't be reverted. I only commented on how the underlying issue could be addressed.

Also, if we're reverting, we need to [revert](https://github.com/NixOS/nixpkgs/pull/530338) https://github.com/NixOS/nixpkgs/pull/528060 too.
