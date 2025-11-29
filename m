From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iqtree: 2.3.6 -> 3.0.1
Date: Sat, 29 Nov 2025 22:56:56 +0000
Message-ID: <466377.c3592005485@nixpkgs.nixlore.dev>
In-Reply-To: <466377@nixpkgs.nixlore.dev>
References: <466377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466377#issuecomment-3592005485
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is currently failing for `x86_64-darwin`, but I don't think this is related to the update ([2.4.0 doesn't build either](https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/19790161651))
From looking at the previous PRs for this package, it doesn't seems that `nixpkgs-review` was ever ran on this platform
So let's remove it
