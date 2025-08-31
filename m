From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Sun, 31 Aug 2025 21:39:45 +0000
Message-ID: <437584.c3240432189@nixpkgs.nixlore.dev>
In-Reply-To: <437584@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#issuecomment-3240432189
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past I've prioritized getting the new package in over getting everything using `nixVersions.latest` tested.
I don't get a sense that this first step (this PR) is particularly fast to merge despite that.
Should we add the `nixVersions.latest` bump and have more certainty? That could speed things up if analysis paralysis was the problem.
Assuming we don't get into `staging` territory, that might be preferable?
(`.stable` bumps are for `staging`)
