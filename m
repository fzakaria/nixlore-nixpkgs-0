From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnd: use the default rustPlatform, fix static build
Date: Tue, 24 Nov 2026 17:30:35 +0000
Message-ID: <589914.r6044218607@nixpkgs.nixlore.dev>
In-Reply-To: <589914@nixpkgs.nixlore.dev>
References: <589914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589914#pullrequestreview-6044218607
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. Let me know if you see any other usages of pkgsCross or pkgsStatic around. I'm not going to actively removed them until I get a -vet check merged, but they may be causing problems.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
