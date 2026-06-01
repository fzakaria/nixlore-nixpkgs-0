From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Mon, 01 Jun 2026 15:59:25 +0000
Message-ID: <516980.r4402646784@nixpkgs.nixlore.dev>
In-Reply-To: <516980@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#pullrequestreview-4402646784
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it would be nice for this option to be compatible with downstream changes in people's overlays. For example, I override some of the python dependencies of immich-machine-learning to get it running on an older CPU.

Maybe you could even move this change into the immich-machine-learning package and add an `acceleration` argument to that package to select which acceleration to use.
