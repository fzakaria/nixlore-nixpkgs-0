From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvm{,Product}: uncurse
Date: Sun, 05 Jul 2026 21:57:41 +0000
Message-ID: <479146.c4887726049@nixpkgs.nixlore.dev>
In-Reply-To: <479146@nixpkgs.nixlore.dev>
References: <479146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479146#issuecomment-4887726049
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i don't think i need to rebase since there are no conflicts

Any reviewer is going to ask you to rebase given the date of your last push. 

The only way you'd get a conflict flagged here is if someone else pushed a change to this derivation. That doesn't mean that one of the dependencies hasn't changed such that this will stop working (which is why we always bring the package up to date before approving.)
