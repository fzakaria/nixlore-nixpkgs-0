From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 24 Jul 2025 08:46:38 +0000
Message-ID: <426401.c3112600322@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3112600322
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: 19.2.3 was tagged last week, we might be seeing a patch release soon-ish.

I found another build failure on Fedora against Apache Arrow 20 (https://tracker.ceph.com/issues/71269) for which the linked fix (https://github.com/ceph/s3select/pull/169) in `s3select` is not included in the ceph 19.2.3 (also [discussed](https://tracker.ceph.com/issues/71269#note-1) on that Ceph issue).

So just the point release will probably not help with this issue unfortunately (@benaryorg probably already knows that due to being on that Github PR, but I thought to write it here explicitly).

For peopel who want to check which [`s3select`](https://github.com/ceph/s3select) version is in a given Ceph version's submodule, it's in `src/s3select`; it seems Github search (`t` key) hides submodules in search results.
