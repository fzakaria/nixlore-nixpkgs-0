From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Wed, 14 Oct 2026 03:31:24 +0000
Message-ID: <570194.r5512734602@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#pullrequestreview-5512734602
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After 7 hours of building, OpenJDK 8, 11, 17, 21, and 25 all built and ran with no issues. Considering that build involved ~1100 total packages, I'd call that a good enough test for me.

I assume a followup treewide PR will take care of removing redundant `runHook`s

Reviewed-by: Infinidoge <Infinidoge@users.noreply.github.com>
