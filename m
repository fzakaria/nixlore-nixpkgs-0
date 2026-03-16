From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel: zram / zswap module should default to upstream default algorithm
Date: Mon, 16 Mar 2026 07:11:31 +0000
Message-ID: <499759.c4065574865@nixpkgs.nixlore.dev>
In-Reply-To: <499759@nixpkgs.nixlore.dev>
References: <499759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499759#issuecomment-4065574865
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel default here doesn't _really_ matter in practice, because most systems in the wild will be using zram-generator anyway. That said, the two should probably be kept in sync, and they should probably default to whatever value we find appropriate. It would be very cool to have a VM test here, running the same benchmark on different RAM configurations/zram/zswap setups, and then we can use that to figure out what a good default is.
