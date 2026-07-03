From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix pkgsStatic itemize test failure
Date: Fri, 03 Jul 2026 00:31:17 +0000
Message-ID: <537498.r4621915541@nixpkgs.nixlore.dev>
In-Reply-To: <537498@nixpkgs.nixlore.dev>
References: <537498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537498#pullrequestreview-4621915541
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great, confirmed this fixes static builds, and doesn't break other cross targets, e.g. pkgsCross.aarch64-multiplatform.
