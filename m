From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/top-level/metrics.nix: tidy, speed up, and document what's happening in this file
Date: Tue, 16 Sep 2025 12:52:02 +0000
Message-ID: <442477.r3229682514@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477#pullrequestreview-3229682514
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look. I've pushed a new version that fixes the places I missed a clean commit separation.

It made me realize that I don't have a great workflow for commit-stack (what I call patch stack) editing in Git... it's mostly `git rebase -i` and then some hand-editing. Do you use something better?
