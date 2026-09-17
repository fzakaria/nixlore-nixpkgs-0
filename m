From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-2: add x-initrd.mount to nixStoreMountOpts
Date: Thu, 17 Sep 2026 14:37:42 +0000
Message-ID: <560805.c5716207578@nixpkgs.nixlore.dev>
In-Reply-To: <560805@nixpkgs.nixlore.dev>
References: <560805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560805#issuecomment-5716207578
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing this patch is going to break a supported systemd feature.

Our shutdown test in nixosTests.systemd keeps working so I cannot verify this claim. Please check the test and confirm that it indeed tests the shutdown and if not we need to change the test to actually test this feature.

> . "I only care that the error message in our tests goes away, not if it's correct" is a completely ridiculous extent to take this to, @nikstur.

This is not what I said. I said I care about observable behavior and I cannot observe shutdown scripts not working.
