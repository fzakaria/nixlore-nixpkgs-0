From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resvg: generate pkg-config file
Date: Tue, 03 Nov 2026 14:38:21 +0000
Message-ID: <582684.r5754083853@nixpkgs.nixlore.dev>
In-Reply-To: <582684@nixpkgs.nixlore.dev>
References: <582684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582684#pullrequestreview-5754083853
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds
- [x] pkg-config test passes

diff looks good, main difference between this and the arch build is `--all-features` but we do not build with all features so I think that's fine.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
