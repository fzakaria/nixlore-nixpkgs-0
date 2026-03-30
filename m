From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/pinned: update
Date: Mon, 30 Mar 2026 01:33:39 +0000
Message-ID: <504253.c4151594972@nixpkgs.nixlore.dev>
In-Reply-To: <504253@nixpkgs.nixlore.dev>
References: <504253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504253#issuecomment-4151594972
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not even sure how the checkout action would be affected by the pin bump: the action is checked out from the target branch (no pin involved), and the action does not use nix at all. But 4787f35ede84f01e57d649ca694070516db8032e and 79f6bf1d2d3a764dcd2051bac65deb3d3d529add both happened since the last bump...
