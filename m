From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gowitness: buildGo123Module -> buildGoModule
Date: Thu, 21 Aug 2025 23:01:59 +0000
Message-ID: <435678.c3212310677@nixpkgs.nixlore.dev>
In-Reply-To: <435678@nixpkgs.nixlore.dev>
References: <435678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435678#issuecomment-3212310677
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI only fails because no comparison artifact can be found. As per comments in the CI runs, this is the norm when the branch had previously failed to eval. `gowitness` was successfully built locally, so this PR should be ready to go
(This also prevents nixpkgs-review runs, so the inclined reviewer will have to run
`nix build github:bengsparks/nixpkgs/gowitness-ci-fix#gowitness`)
