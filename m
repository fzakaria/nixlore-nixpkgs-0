From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.12.0 -> 1.13.0
Date: Thu, 05 Feb 2026 03:43:26 +0000
Message-ID: <487076.c3850898926@nixpkgs.nixlore.dev>
In-Reply-To: <487076@nixpkgs.nixlore.dev>
References: <487076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487076#issuecomment-3850898926
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, though note that: 
- #459569 is already open for this, but has not moved due to test failures documented in my comment there. A fix for the issue upstream with bats should be included in the next release, so I am inclined to wait for them to cut one. If this strikes you as urgent, you'll likely need to include a patch from that PR in yours. (You can run the tests with `nix-build -A bats.tests`.) 
- For future reference: It isn't enough to just update the version number. The hash needs to be updated as well.
