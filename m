From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build with arrow 20
Date: Mon, 28 Jul 2025 14:16:28 +0000
Message-ID: <426609.c3127447348@nixpkgs.nixlore.dev>
In-Reply-To: <426609@nixpkgs.nixlore.dev>
References: <426609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426609#issuecomment-3127447348
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, yes, thanks for the PR from my side too.
Given that we're not forced to bump to arrow 20 yet, we'll likely stay on 19 just to make sure that we're not introducing breakage, especially since arrow seems to be tied to some cryptography code from what I remember.
If the next major release of Ceph hasn't baked in the patch for arrow 20 I might just cherry-pick this commit at that point tho ^^
