From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuxedo-drivers: tuxedo-drivers.pkg missing
Date: Mon, 17 Nov 2025 09:42:07 +0000
Message-ID: <462043.c3540826249@nixpkgs.nixlore.dev>
In-Reply-To: <462043@nixpkgs.nixlore.dev>
References: <462043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462043#issuecomment-3540826249
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I did not expect, that setting an incompatible kernel version already makes this fail during system build, but when you provide a compatible package it builds.

I opened a PR with this simple implementation. We still can discuss naming or what should be in the description.
