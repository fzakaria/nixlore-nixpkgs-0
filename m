From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling: 1.0 -> 1.2
Date: Wed, 03 Sep 2025 00:27:23 +0000
Message-ID: <439741.r3178552056@nixpkgs.nixlore.dev>
In-Reply-To: <439741@nixpkgs.nixlore.dev>
References: <439741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439741#pullrequestreview-3178552056
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, this looks good to me and seems to work fine on Darwin! Happy to merge when you’re satisfied with the `xeus-cling` changes, as I have not tested that.

I hope that some of the stuff in https://github.com/NixOS/nixpkgs/pull/439740 can be of use in future to potentially simplify the derivation here and make it more robust to changes in our wrappers (e.g. we’re moving to using the system libc++ on Darwin, which might require adjustments here). But this meets my primary goal of getting the old LLVM versions out of Nixpkgs, so I am very happy with it, thank you! :)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
