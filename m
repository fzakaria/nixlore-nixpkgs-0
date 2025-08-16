From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.20.8 -> 4.22.3
Date: Sat, 16 Aug 2025 08:39:48 +0000
Message-ID: <433796.r3125749592@nixpkgs.nixlore.dev>
In-Reply-To: <433796@nixpkgs.nixlore.dev>
References: <433796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433796#pullrequestreview-3125749592
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, tests pass, and the build failures (`samba4FUll` and qemu) are because `ceph` is broken. The samba changes here LGTM, though i am not exactly a user/expert and don't want to be either.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
