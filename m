From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/pinned: update
Date: Fri, 10 Oct 2025 00:17:06 +0000
Message-ID: <450451.c3387847836@nixpkgs.nixlore.dev>
In-Reply-To: <450451@nixpkgs.nixlore.dev>
References: <450451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450451#issuecomment-3387847836
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also brings us nixfmt 1.1.0, and it looks like we'll need a treewide reformat due to the indentation fix.

I.e. one commit bumping the pinned version, another commit doing the reformat, a third commit adding the git-blame-ignore-revs entry.
