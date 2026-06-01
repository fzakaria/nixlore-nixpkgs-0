From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: fuse -> fuse3
Date: Mon, 01 Jun 2026 09:53:44 +0000
Message-ID: <526670.c4591467132@nixpkgs.nixlore.dev>
In-Reply-To: <526670@nixpkgs.nixlore.dev>
References: <526670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526670#issuecomment-4591467132
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the go-fuse change in 2021 which checks fusermount3 binary first, then fusermount https://github.com/hanwen/go-fuse/commit/934a183ed91446d218b5471c4df9f93db039f6e1

Not sure if the wrapper is still needed and I unfortunately have no time to test now (i don't use gocryptfs atm)
