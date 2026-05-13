From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_4: 2.4.1 -> 2.4.2
Date: Wed, 13 May 2026 08:49:59 +0000
Message-ID: <519604.c4439077890@nixpkgs.nixlore.dev>
In-Reply-To: <519604@nixpkgs.nixlore.dev>
References: <519604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519604#issuecomment-4439077890
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> handle this by increasing the kernelMinSupportedMajorMinor to 5.14

that will work, along with a comment noting that this is a temporary workaround, and a link to https://github.com/openzfs/zfs/issues/18528

> Or patch the kernel with this commit that introduced the function? There shouldn't be any regressions, right?

you never know with these things, let's aim for the safer option above

> The unavailability of zfs in a version that's officially deemed compatible with 7.0 is blocking kernel 7 adoption, after all.

yup, that's fair; the 7.0 tests pass, after all
