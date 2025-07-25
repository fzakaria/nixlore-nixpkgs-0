From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Fri, 25 Jul 2025 19:46:08 +0000
Message-ID: <426401.c3120134463@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3120134463
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personal opinion: if the in-tree snappy breaks Ceph then we should fix the in-tree snappy such that our entire tree works properly without duplicating versions of it.

@benaryorg fine by me in general, especially if the rest of nixpkgs is happy with it; but if the rest of nixpkgs wants to move on to a newer version of some library that Ceph with its "we test with versions from RHEL" approach doesn't support, reviving old versions can be a good way to allow nixpkgs to stay "fresh".

> Especially given [there was some code in there before that PR that explicitly mentions compatibility with Ceph](https://github.com/NixOS/nixpkgs/pull/406663/files).

I asked some details about that now here: https://github.com/NixOS/nixpkgs/pull/406663#pullrequestreview-3056626787
