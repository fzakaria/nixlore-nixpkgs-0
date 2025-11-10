From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.12.0 -> 1.14.0
Date: Mon, 10 Nov 2025 01:59:43 +0000
Message-ID: <459569.r3440566545@nixpkgs.nixlore.dev>
In-Reply-To: <459569@nixpkgs.nixlore.dev>
References: <459569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459569#pullrequestreview-3440566545
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Confirmed I also see two failing tests (96 Debug trap must only override variables that are prefixed with BATS_, 338 don't choke on setup_suite errors) in bats' own test suite via `nix-build -A bats.tests`.

Will need to investigate why they're failing.
