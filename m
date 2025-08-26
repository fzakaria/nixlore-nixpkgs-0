From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.30.0 -> 2.0.3; nixos/synthing: fix flags against 2.0
Date: Tue, 26 Aug 2025 21:27:34 +0000
Message-ID: <436432.r3157344506@nixpkgs.nixlore.dev>
In-Reply-To: <436432@nixpkgs.nixlore.dev>
References: <436432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436432#pullrequestreview-3157344506
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems `nixosTests.syncthing-many-devices` was failing previously, so that's probably fine

I'd recommend squashing these commits down, since the build fixes for the module tests are technically part of the bump, and might cause some pain in any bisection later

Otherwise LGTM!
