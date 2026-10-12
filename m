From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Mon, 12 Oct 2026 02:34:13 +0000
Message-ID: <571418.c6116717169@nixpkgs.nixlore.dev>
In-Reply-To: <571418@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#issuecomment-6116717169
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [0.7.0](https://github.com/storytold/photocraft/releases/tag/v0.7.0) has been released. Planning on bumping this branch, or will we get it updated in a follow-up PR?

This PR is already on 0.7.0

For @Cleboost, can you rebase this PR on top of the craft-fonts PR? That way CI can succeed; once that PR is merged `git rebase master` should recognize that the commits were already merged and clear them. This isn't urgent though; just do it if photocraft updates again soon.
