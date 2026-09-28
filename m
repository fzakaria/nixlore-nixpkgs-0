From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] aws-*: upgrade AWS C libraries to latest versions
Date: Mon, 28 Sep 2026 03:25:31 +0000
Message-ID: <565568.c5862741384@nixpkgs.nixlore.dev>
In-Reply-To: <565568@nixpkgs.nixlore.dev>
References: <565568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565568#issuecomment-5862741384
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, built `pkgsCross.aarch64-multiplatform.aws-sdk-cpp` and `pkgsStatic.aws-sdk-cpp`. pkgsMusl seems to be blocked by unrelated dependers, but pkgsStatic is musl-built so I'll take that as sufficient testing.
