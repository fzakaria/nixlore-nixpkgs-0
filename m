From: "oryktos" <oryktos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.imageio: Not working on x86-64
Date: Thu, 29 Oct 2026 02:10:26 +0000
Message-ID: <580269.c6485951138@nixpkgs.nixlore.dev>
In-Reply-To: <580269@nixpkgs.nixlore.dev>
References: <580269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580269#issuecomment-6485951138
X-GitHub-Login: oryktos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could do, thank you for having a look.  My main use-case at the moment is reading and writing TIFF data, plus general graphics/plotting as WEBP, so the PNG tests are not critical.

I've a working build from a pinned version about a month ago, but wanted to update re. the eMudhra fiasco.  A handful of digs into other related things shows my network traffic will (correctly) fail if attempting to use a compromised CA certificate, so it may not be so critical for security as I thought.
