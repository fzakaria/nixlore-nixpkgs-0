From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sun, 27 Jul 2025 23:31:39 +0000
Message-ID: <427905.c3124793192@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3124793192
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting back to "request changes" just to check where the hash mismatch comes from; beyond that it's still good to merge.

While rebasing it seems I pulled in the hash for an older patch revision (`https://build.opensuse.org/public/source/openSUSE:Factory/snappy/reenable-rtti.patch?rev=a759aa6fba405cd40025e3f0ab89941d`).
So the mismatch is correct and yet another FOD fail on my end (I keep messing those up and I'm used to compilers yelling at me when I do).

Updated the hash.
