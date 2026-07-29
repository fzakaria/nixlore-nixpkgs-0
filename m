From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-desktop: init at 26.07
Date: Wed, 29 Jul 2026 14:34:16 +0000
Message-ID: <543940.c5119195802@nixpkgs.nixlore.dev>
In-Reply-To: <543940@nixpkgs.nixlore.dev>
References: <543940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543940#issuecomment-5119195802
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we also need to update electron, `npmHash` whenever there's an update from `gomuks-web`. The best solution seems to update this package from `gomuks-web`. Once this PR is merged, and I have discussed it with the maintainer of `gomuks-web` (cc @katjakwast ), I will open another PR to fix this issue.

I already have the PR opened #547270 . This is a tiny bit out of scope for this PR, but I would welcome comments on what I tried.
