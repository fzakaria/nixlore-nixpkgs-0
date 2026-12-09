From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] chromium,chromedriver: 158.0.8127.107 -> 159.0.8154.58
Date: Wed, 09 Dec 2026 19:18:46 +0000
Message-ID: <599648.r6267527343@nixpkgs.nixlore.dev>
In-Reply-To: <599648@nixpkgs.nixlore.dev>
References: <599648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599648#pullrequestreview-6267527343
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`x86_64-linux` builds without issue and tests pass.

`aarch64-linux` on the other hand has been building for 4 hours now on the overloaded community builder (`aarch64-build-box.nix-community.org`) and will likely take another 3 or so hours to finish. The likelihood of `aarch64-linux` failing to build but not `x86_64-linux` is low, and I'd rather not wait another day to merge.

Let's just hope this does not end up being a channel blocker on `aarch64-linux`. It's very rare, but did happen in the past 🫠 

PS: I would usually post the output of a `nixpkgs-review` run on `x86_64-linux`, but my previous run has since been invalidated by #599658

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
