From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sat, 26 Jul 2025 20:37:44 +0000
Message-ID: <427905.c3123364526@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3123364526
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi @pbsds in this PR we revert the removal of the `snappy` RTTI patch from:

https://github.com/NixOS/nixpkgs/pull/406663#pullrequestreview-3056626787

Please point out if for some reason there might a problem with that (even better, do you know why that was removed in the first place?).
