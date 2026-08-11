From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdrhistogram_c: fix pkgsStatic build
Date: Tue, 11 Aug 2026 10:15:24 +0000
Message-ID: <551082.r4905111411@nixpkgs.nixlore.dev>
In-Reply-To: <551082@nixpkgs.nixlore.dev>
References: <551082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551082#pullrequestreview-4905111411
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have tried to build hdrhistogram_c and packages directly depends on it.

dependents are all failing but it was failing because of this package unable to build. So no regression.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
