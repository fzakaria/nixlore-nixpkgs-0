From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_7: init at 3.7.2, etcd: update to 3.7
Date: Tue, 27 Oct 2026 07:19:46 +0000
Message-ID: <526917.c6436103999@nixpkgs.nixlore.dev>
In-Reply-To: <526917@nixpkgs.nixlore.dev>
References: <526917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526917#issuecomment-6436103999
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's out of `passthru.deps` because it's an entirely new package, but the binary is still in the package output : https://search.nixos.org/packages?channel=unstable&query=etcd#show=etcd

So instead of building the three binaries / modules separate from each other and symlinking them, we now build all the binaries / modules at once? Nice, thanks I've missed that.
