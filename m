From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Wed, 12 Aug 2026 10:42:31 +0000
Message-ID: <548582.c5265636892@nixpkgs.nixlore.dev>
In-Reply-To: <548582@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#issuecomment-5265636892
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have taken the liberty to force-push into this PR the not-yet-done small fixes from the review above (better commit messages, removal of permuting declaration order).

I am OK to merge this now to unblock ceph, especailly since the `arrow-cpp` only affect the Ceph `s3select`, which neither @benaryorg nor me are using and thus cannot validate very easily anyway.
