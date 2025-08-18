From: "MartiniMoe" <MartiniMoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sointu: 0.4.1-unstable-2025-08-13 -> 0.4.1
Date: Mon, 18 Aug 2025 10:22:55 +0000
Message-ID: <434235.r3127775483@nixpkgs.nixlore.dev>
In-Reply-To: <434235@nixpkgs.nixlore.dev>
References: <434235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434235#pullrequestreview-3127775483
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is **not** built from the tagged 0.4.1 release of sointu! There has not been a tagged release of sointu for some time now, so I used a commit from the master branch as rev and set the version as described here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

So how to handle this pull request? Could we just close it?
