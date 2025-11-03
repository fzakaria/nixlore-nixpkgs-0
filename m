From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxKernel.kernels.linux_rt_{}: sha256 -> hash
Date: Mon, 03 Nov 2025 20:53:10 +0000
Message-ID: <453871.c3482557554@nixpkgs.nixlore.dev>
In-Reply-To: <453871@nixpkgs.nixlore.dev>
References: <453871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453871#issuecomment-3482557554
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI This PR just broke all jj-based Nixpkgs checkouts. jj does not allow commits without an email to be pushed, and so if your checkout contains this PR, you cannot push *any* branches/bookmarks afterwards. If you really don't want to associate yourself with an email, leaving in a nonsense email address would be a much better idea than just not having one.
