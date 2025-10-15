From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: fix heap buffer overflow in SSH custom credential handling
Date: Wed, 15 Oct 2025 21:43:20 +0000
Message-ID: <452376.c3408413165@nixpkgs.nixlore.dev>
In-Reply-To: <452376@nixpkgs.nixlore.dev>
References: <452376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452376#issuecomment-3408413165
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this can go to `master` if the patch isn't used for `nix` libgit2 dependency. Otherwise this would have to go through `staging-nixos` branch as it rebuilds all the nixosTests.
