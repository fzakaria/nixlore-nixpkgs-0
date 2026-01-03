From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use gnu17 compat for xinetd (#476485)
Date: Sat, 03 Jan 2026 04:08:11 +0000
Message-ID: <476490.r3624181743@nixpkgs.nixlore.dev>
In-Reply-To: <476490@nixpkgs.nixlore.dev>
References: <476490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476490#pullrequestreview-3624181743
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please reword your commit message and PR title. You can use something like `xinetd: fix build on GCC 15`. There is no need to include the issue ID in both titles. Instead, put `Closes https://github.com/NixOS/nixpkgs/issues/476485` in PR description, which enables GitHub to automatically reference this PR in that issue and close it once this PR is merged.
