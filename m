From: "James-1701" <James-1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 13:51:24 +0000
Message-ID: <494583.c3973069429@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3973069429
X-GitHub-Login: James-1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on the same upgrade based on the work from nh2's branch. I got all the test to passing too and am running into the same ImportErrors. My approach has been using a backport of the patch from ceph/ceph#66794. It doesn't look like we took the same approach to this, but here's my work on this so far if it helps: github.com/James-1701/nixpkgs/tree/ceph-20
