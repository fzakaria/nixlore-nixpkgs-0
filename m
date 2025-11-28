From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Fri, 28 Nov 2025 16:27:46 +0000
Message-ID: <451447.c3589866257@nixpkgs.nixlore.dev>
In-Reply-To: <451447@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#issuecomment-3589866257
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased again, removed all packages that have been fixed as of https://hydra.nixos.org/eval/1820524 or dropped. Still no changes beyond running `git checkout HEAD^ -- some/file` (or fixing a merge conflict) and updating the comments.
