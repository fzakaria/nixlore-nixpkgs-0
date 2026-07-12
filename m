From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Sun, 12 Jul 2026 13:11:25 +0000
Message-ID: <540863.c4951299502@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4951299502
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260712131125.q7-1q_EJ8GMSk6qa8YmPAEv62qPuzKPQKJ4edHYbuX0@z>

The issues I see with this pr is context switching and sync issues across the ecosystems. Because lets say a modular service was created in a pr and wants let's say set's an option for systemd and finit, how would you do that without upstream that section first? I have to now I have create a pr in finix, merge it first then merge the upstream pr.

Unless you can find a way to do this without sync/context switching issues, I don't think this is good idea IMHO.
