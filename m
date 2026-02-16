From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: init at 0.4.4
Date: Mon, 16 Feb 2026 22:49:42 +0000
Message-ID: <490977.r3810810452@nixpkgs.nixlore.dev>
In-Reply-To: <490977@nixpkgs.nixlore.dev>
References: <490977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490977#pullrequestreview-3810810452
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution and for adding the `entire` package to nixpkgs!

Before this can be merged, could you please squash your commits and update the commit messages to follow the [nixpkgs commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)? The expected format is:

`(pkg-name): (from -> to | init at version | refactor | etc)`

Currently several of your commits use Conventional Commits style, which isn't the convention used in nixpkgs.
Ideally this PR would be squashed down to two clean commits:

`maintainers: add sheeeng`
`entire: init at 0.4.4`

Let me know if you have any questions — happy to help!
