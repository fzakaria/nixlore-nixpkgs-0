From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Use full path to mount(8) when remounting FUSE fs
Date: Thu, 04 Sep 2025 09:42:02 +0000
Message-ID: <438670.c3252837854@nixpkgs.nixlore.dev>
In-Reply-To: <438670@nixpkgs.nixlore.dev>
References: <438670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438670#issuecomment-3252837854
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is a bit of C code shelling out (and I smell a string splitting issue for paths with spaces or special characters here) instead of invoking the appropriate bit of library code that mount inevitably ends up calling.…

I filed this as: https://tracker.ceph.com/issues/72872
