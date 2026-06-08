From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daphne: 4.2.1 -> 4.2.2
Date: Mon, 08 Jun 2026 00:53:32 +0000
Message-ID: <529098.c4644651755@nixpkgs.nixlore.dev>
In-Reply-To: <529098@nixpkgs.nixlore.dev>
References: <529098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529098#issuecomment-4644651755
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why only aarch64-darwin fails to build. It has recently failed to build on hydra though nixpkgs-review-gha could not reproduce that error. I think it's okay given all Linux builds fine and x86_64-darwin builds fine. + the package this PR updates builds fine on aarch64-darwin.
