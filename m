From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msp430Newlib: fix unresolved infinite-recursion for cross-compilation pkgsCross
Date: Thu, 03 Dec 2026 03:54:01 +0000
Message-ID: <596889.r6163422974@nixpkgs.nixlore.dev>
In-Reply-To: <596889@nixpkgs.nixlore.dev>
References: <596889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596889#pullrequestreview-6163422974
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, yeah this is a semi-common issue people hit. The issue being that package from the package set are for the host, while if you want to run something on the builder you want it for the build platform.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
