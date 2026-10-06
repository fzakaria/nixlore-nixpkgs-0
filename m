From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] expat: 2.8.5 -> 2.9.0
Date: Tue, 06 Oct 2026 03:55:55 +0000
Message-ID: <570640.r5423619151@nixpkgs.nixlore.dev>
In-Reply-To: <570640@nixpkgs.nixlore.dev>
References: <570640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570640#pullrequestreview-5423619151
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine. built `expat.tests` on x86_64-linux, and `expat` on aarch64-linux.

backportability: this does *deprecate* some functionality, but imo this is fine since it doesn't hard-break anything. expat *will* have more vulnerabilities in the time between now and 26.05 going unsupported. just fetching patches seems like it will be much more work than taking updates where possible, and i'd rather we keep the maintenance of such a core package easy. thus, backporting this seems correct.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
