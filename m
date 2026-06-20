From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Sat, 20 Jun 2026 14:40:52 +0000
Message-ID: <514056.r4537450895@nixpkgs.nixlore.dev>
In-Reply-To: <514056@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#pullrequestreview-4537450895
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference: `git merge-base origin/master origin/staging` will return a commit on which no staging-specific changes have been made. Basing your PR on that state avoids a LOT of potentially expensive compilations making testing easier. Whenever i see a staging PR, that is the first thing i do for testing. Just need to be a bit careful to also pick the libnice bump onto the branch.
