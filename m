From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MATE desktop and nixosTests.mate fail to evaluate: mate-themes was removed but the module still installs it
Date: Sat, 01 Aug 2026 16:54:13 +0000
Message-ID: <548127.c5152421095@nixpkgs.nixlore.dev>
In-Reply-To: <548127@nixpkgs.nixlore.dev>
References: <548127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548127#issuecomment-5152421095
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feel free to send a PR containing a revert of that package drop and removal of the problematic murrine dependency, analogous to the other similar PRs. Bonus points for picking up maintenance of it, so people who actually care about it get notified next time something is wrong with it.
