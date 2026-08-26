From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Wed, 26 Aug 2026 15:33:27 +0000
Message-ID: <503891.c5427539685@nixpkgs.nixlore.dev>
In-Reply-To: <503891@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#issuecomment-5427539685
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a bit of searching outside the little box that I care about and tracked down the packages that could be affected by this bump. Stuff like `ceres-solver`, `cholmod-extra`, `python3Packages.cvxopt` and a few others. With a little work, they were all pretty trivial to fix up, but I'm wondering what the convention is here. Should I make all the changes in this PR as part of the fallout? Or in a separate PR for each one?
