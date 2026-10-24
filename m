From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Sat, 24 Oct 2026 16:55:39 +0000
Message-ID: <525313.c6386966442@nixpkgs.nixlore.dev>
In-Reply-To: <525313@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-6386966442
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  My case is that this PR changes 16 files with pseudo-random vibeslop changes, which I highly doubt package maintainer will merge in.

Ok fair, I'd still like to get the `sevenzipjbinding` source build into master, so we can at least have Ghidra running natively on macOS

This will need to be done eventually anyway, since we won't be able to rely on Rosetta 2 to run Ghidra on macOS 28
