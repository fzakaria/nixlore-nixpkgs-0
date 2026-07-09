From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.309.1 -> 0.311.1
Date: Thu, 09 Jul 2026 16:23:35 +0000
Message-ID: <539623.c4927288582@nixpkgs.nixlore.dev>
In-Reply-To: <539623@nixpkgs.nixlore.dev>
References: <539623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539623#issuecomment-4927288582
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. These tests are either new or have been updated, and now depend on having a network (see [avahi](https://avahi.org/))). 
They fail when they try to start a eebus server within the test.

I see other tests have been skipped due to requiring network https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ev/evcc/package.nix#L85-L91

Should we skip these three new tests as well? TestEEBus, TestControlBoxGridGuardHeartbeat, TestShipPairing
