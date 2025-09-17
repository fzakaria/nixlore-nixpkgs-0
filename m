From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] treewide: add --extra-experimental-features nix-command to nix hash invocations
Date: Wed, 17 Sep 2025 17:07:56 +0000
Message-ID: <442689.c3303878070@nixpkgs.nixlore.dev>
In-Reply-To: <442689@nixpkgs.nixlore.dev>
References: <442689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442689#issuecomment-3303878070
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work here Michael @mdaniels5757. As the author of this PR, I don't think I would backport it. Almost all the changes are in Nix update scripts, which are not appropriate in almost every case from being run on the release branch. So the backport work (if the PR includes changes to the merge script) is just to drop those changes.
