From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Sat, 23 Aug 2025 22:30:45 +0000
Message-ID: <435596.c3217452307@nixpkgs.nixlore.dev>
In-Reply-To: <435596@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#issuecomment-3217452307
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surprise... the `haskell-updates` branch includes commits from ... `haskell-updates`, so `haskell-updates` itself would be a better target :D

Could we exclude the `head_ref` if the PR's repo owner is the same as the workflow's repo owner (i.e. not a PR from a fork)?

That way you would never attempt to match a branch against itself.
