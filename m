From: "eduhoribe" <eduhoribe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: Fix upstream version number
Date: Mon, 08 Dec 2025 21:48:30 +0000
Message-ID: <468175.c3629141525@nixpkgs.nixlore.dev>
In-Reply-To: <468175@nixpkgs.nixlore.dev>
References: <468175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468175#issuecomment-3629141525
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it really isn't a big deal.

This PR applies the patch conditionally, but it may be best to do it unconditionally as a reminder to remove it once the version is updated. None are 100% to my liking too...

Judging by the lack of activity on the [issue mentioned above](https://github.com/OrcaSlicer/OrcaSlicer/issues/10955), I don't really think that upstream will release a new version just for this minor bug, but I can try either way.

Another thing we can do is switch the reference from the tag [`v2.3.1`](https://github.com/OrcaSlicer/OrcaSlicer/blob/v2.3.1/version.inc#L13) to the branch [`release/2.3.1`](https://github.com/OrcaSlicer/OrcaSlicer/blob/release/v2.3.1/version.inc#L13), which has the correct version as reported by @lodriguez, but some changes will be lost.
