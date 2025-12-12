From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_6_18.nvidia_x11: Fails to build due to get_dev_pagemap API change
Date: Fri, 12 Dec 2025 19:57:02 +0000
Message-ID: <467814.c3647944530@nixpkgs.nixlore.dev>
In-Reply-To: <467814@nixpkgs.nixlore.dev>
References: <467814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467814#issuecomment-3647944530
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not in the release notes, but the production version released yesterday ([580.119.02](https://www.nvidia.com/en-us/drivers/details/259042/)) should fix it I think. From quickly glancing through the code... PR for this update is #470229.
