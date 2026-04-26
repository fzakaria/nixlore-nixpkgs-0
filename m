From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: Enable by default
Date: Sun, 26 Apr 2026 10:03:08 +0000
Message-ID: <512584.c4321779128@nixpkgs.nixlore.dev>
In-Reply-To: <512584@nixpkgs.nixlore.dev>
References: <512584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512584#issuecomment-4321779128
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now every service that takes over /etc/resolv.conf needs to explicitly disable resolvconf, right?
I'm on mobile currently, but did you look for any other existing such services in-tree?

I'm also wondering if we can somehow avoid breakage for out of tree services.
