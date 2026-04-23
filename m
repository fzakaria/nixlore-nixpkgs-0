From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 13.2.0 -> 14.2.0
Date: Thu, 23 Apr 2026 22:54:04 +0000
Message-ID: <472110.c4308841874@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110#issuecomment-4308841874
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR suggests to update xsimd to 14.1.0 at the moment, but it doesn't fix the upstream issue, see [xtensor-stack/xsimd#1232](https://github.com/xtensor-stack/xsimd/issues/1232) . I'm still hesitent as for the revert.
> 
> If you are very eager to make this version bump happen, maybe try to build on aarch64-linux a few of the direct dependencies of xsimd. Try to do that on branch `master` to reduce the amount of required builds to a minimum.

Thanks I leaved a comment in the upstream ticket. My concern is that this doesn't seem to get enough attention from upstream maintainer so it might not get fixed anytime soon. Given that many other distro have updated to 14, so unsure if it actually makes sense to hold off the update in nixpkgs. If the bug have little practical impact on downstream packages, it should maybe be considered as an upstream bug and shouldn't block the update here.

Unfortunately I don't have aarch64 machine to test
