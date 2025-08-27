From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 14:43:44 +0000
Message-ID: <437434.r3160129697@nixpkgs.nixlore.dev>
In-Reply-To: <437434@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#pullrequestreview-3160129697
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This could also be inconvenient for downstream/out-of-tree projects that leverage `lib.maintainers`. However that shouldn't mean nixpkgs should keep inactive maintainers just in case they are used out-of-tree.

Such projects can of course vendor the removed maintainers in their repo, when they update to a nixpkgs revision that no longer includes them in `lib.maintainers`.

---

Regardless of my above musing, the new wording better describes what we actually do in practice. It isn't really an actual policy change..

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
