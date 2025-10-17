From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 12.0.4 -> 13.0.0
Date: Fri, 17 Oct 2025 00:51:13 +0000
Message-ID: <452623.r3347606927@nixpkgs.nixlore.dev>
In-Reply-To: <452623@nixpkgs.nixlore.dev>
References: <452623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452623#pullrequestreview-3347606927
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump regressed our `checkPhase` because of <https://codeberg.org/forgejo/forgejo/pulls/9208>.

I opened #452772 to fix this.
