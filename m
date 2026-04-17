From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bird: start bird after network.target
Date: Fri, 17 Apr 2026 12:19:23 +0000
Message-ID: <510865.r4128673150@nixpkgs.nixlore.dev>
In-Reply-To: <510865@nixpkgs.nixlore.dev>
References: <510865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510865#pullrequestreview-4128673150
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this would work with systems were bird being started and running is part of them being online.
So for example if you've only got addresses (and a prefix) configured on your interface(s) but all routes (including a potential default route) are received and setup by bird then this probably would cause problem.

Not yet sure if there are other options of dealing with this sort of thing on a nixpkgs level instead of just extending your local config of the bird service.
