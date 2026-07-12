From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Sun, 12 Jul 2026 07:06:29 +0000
Message-ID: <540863.r4679595553@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#pullrequestreview-4679595553
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260712070629.87lBgprmV5hEhmOIWEwn3o397iyANr8afwtQZtO6peg@z>

hmm, i am not a big fan of having half of the modular service in a separate directory while leaving the other half in `pkgs/by-name`. this just fractures it without a clear gain. having all modular services in their own directory (`services/by-name` or similar?) would be more sensible.
