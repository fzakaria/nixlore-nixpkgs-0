From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fuse3
Date: Tue, 09 Jun 2026 02:38:12 +0000
Message-ID: <529717.c4655498782@nixpkgs.nixlore.dev>
In-Reply-To: <529717@nixpkgs.nixlore.dev>
References: <529717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529717#issuecomment-4655498782
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mounting via FUSE works exactly the same for both the current build and the one with the proposed change.
Everything behaves pretty much the same so I had to look at `lsof -nPp` to make sure it had in fact opened the *fuse3* shared objects, which it did.
So I guess this change basically Just Works™, yay!
