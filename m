From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sat, 15 Nov 2025 01:33:07 +0000
Message-ID: <451447.c3535302940@nixpkgs.nixlore.dev>
In-Reply-To: <451447@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#issuecomment-3535302940
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed merge conflicts, updated with two recent evals ([1809932](https://hydra.nixos.org/eval/1809932) and [1820178](https://hydra.nixos.org/eval/1820178), and updated the date in the comments.

I only did `git reset HEAD^` and then manually `git restore`d files, so I could not have introduced new issues (except, I suppose, from find-replacing the comments).
