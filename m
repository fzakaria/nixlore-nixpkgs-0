From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_4: apply patch for #18366 (dedup=on data corruption)
Date: Fri, 26 Jun 2026 20:44:00 +0000
Message-ID: <535501.c4813291303@nixpkgs.nixlore.dev>
In-Reply-To: <535501@nixpkgs.nixlore.dev>
References: <535501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535501#issuecomment-4813291303
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that this happens (and solves the problem) on a second machine with a different architecture. Still trying to find a public repro case but I'm seeing python drvs affected the most across the board after nix-store --verify --repair --check-contents, probably because of all the tiny files
