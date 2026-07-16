From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.paho-mqtt: regenerate certificates for tests
Date: Thu, 16 Jul 2026 05:36:24 +0000
Message-ID: <541855.c4988567713@nixpkgs.nixlore.dev>
In-Reply-To: <541855@nixpkgs.nixlore.dev>
References: <541855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541855#issuecomment-4988567713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reports say that this failure blocks about 2.5k jobs on Hydra. I'm even considering to delay the `nixos-unstable` channel update.

I really don't think there's a need for that. Yes, this would prevent people from getting home-assistant from the cache but not much else, since most of those jobs are in tests.home-assistant-components.
