From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fire: disable testFireAsyncio for Python 3.14
Date: Wed, 14 Jan 2026 19:40:17 +0000
Message-ID: <480040.c3751288951@nixpkgs.nixlore.dev>
In-Reply-To: <480040@nixpkgs.nixlore.dev>
References: <480040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480040#issuecomment-3751288951
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec
> 
> > * `nitrokey-fido2-firmware-2.4.1` (needs investigation)
> 
> I get the same error trying to build it on master with `nix build github:NixOS/nixpkgs/master#nitrokey-fido2-firmware`

Yeah, it's the compiler turning a warning into an error. (Which is usually a best practice, but it's biting us here.) You can usually manage this by adding your own cflags.
