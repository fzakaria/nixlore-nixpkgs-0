From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: fuse -> fuse3
Date: Mon, 01 Jun 2026 10:06:34 +0000
Message-ID: <526670.c4591574546@nixpkgs.nixlore.dev>
In-Reply-To: <526670@nixpkgs.nixlore.dev>
References: <526670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526670#issuecomment-4591574546
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the go-fuse change in 2021 which checks fusermount3 binary first, then fusermount [hanwen/go-fuse@934a183](https://github.com/hanwen/go-fuse/commit/934a183ed91446d218b5471c4df9f93db039f6e1)

Here's code in gocryptfs asking `fusermount -V` for its version string: https://github.com/rfjakob/gocryptfs/blob/1a03e993cf898bd66125d88dcd682dc056a398d6/mount.go#L528-L545

> Not sure if the wrapper is still needed and I unfortunately have no time to test now (i don't use gocryptfs atm)

Yeah, let's leave this open for the time being. Maybe someone will beat you or me towards testing it out.
