From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Fri, 02 Oct 2026 15:19:42 +0000
Message-ID: <569264.c5955506194@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5955506194
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg Before/while you pour time into that: My LLM suggests that this `anyio` issue will also occur with newer Python versions, but doesn't currently because nixpkgs only has a recent version of Python 3.12 (namely `3.12.15`) but not of 3.13 and 3.14 so the point release that breaks `anyio` for these isn't in nixpkgs yet:

* https://github.com/python/cpython/issues/156793

It also suggests that this is the `anyio` upstream fix (open PR as of writing from 14 hours ago):

* https://github.com/agronholm/anyio/pull/1374

by nixpkgs contributor @philiptaron.

Open nixpkgs PR that would break it for all versions:

* https://github.com/NixOS/nixpkgs/pull/569174

but the proposed patch is part of that PR:

* https://github.com/NixOS/nixpkgs/pull/569174/changes/c0e4b6c229bd075e27e1ecae610c1b5cc236459d#diff-d17ab6763573bba09bf1438123217048a83138e8c3858095e102a440025731e5R45
