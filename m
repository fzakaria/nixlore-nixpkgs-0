From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Sat, 20 Jun 2026 17:17:50 +0000
Message-ID: <517626.r4538356643@nixpkgs.nixlore.dev>
In-Reply-To: <517626@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#pullrequestreview-4538356643
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested locally on `aarch64-darwin` and `x86_64` linux (`nix-build -A hunk`, install check green; `hunk --version` and `hunk skill path` both resolve correctly). 
These three small suggestions are there mostly to align with upstream's own `nix/package.nix`.

Also since last PR upstream bumped up to v16, so please rename the `init` commit appropriately.
