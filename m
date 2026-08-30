From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: cleanup junit.xml creation
Date: Sun, 30 Aug 2026 23:01:51 +0000
Message-ID: <556413.rc3890787930@nixpkgs.nixlore.dev>
In-Reply-To: <556413.rc3883128618@nixpkgs.nixlore.dev>
References: <556413@nixpkgs.nixlore.dev> <556413.rc3883128618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556413#discussion_r3890787930
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/junit.nix b/nixos/tests/nixos-test-driver/junit.nix
> @@ -0,0 +1,25 @@
> +# This tests the generation of junit files via the test driver.

Done. Now tests that the junit.xml has two testcases. Before this change it would've had 3.
