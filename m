From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.9.0 -> 2.10.0
Date: Wed, 25 Mar 2026 17:41:03 +0000
Message-ID: <497675.c4128490196@nixpkgs.nixlore.dev>
In-Reply-To: <497675@nixpkgs.nixlore.dev>
References: <497675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497675#issuecomment-4128490196
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfect! Thank you for the links -- I swore I had seen a PR to deprecate Magma in PyTorch but couldn't find it again.

Given it seems like they're trying to remove it and (as far as I remember) PyTorch is the only consumer of Magma, does it make sense to keep pushing/maintaining it?

Alternatively, we could flip the switch early and build without Magma.
