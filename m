From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: shrink bootstrap closure
Date: Tue, 28 Apr 2026 21:59:24 +0000
Message-ID: <513872.c4339390335@nixpkgs.nixlore.dev>
In-Reply-To: <513872@nixpkgs.nixlore.dev>
References: <513872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513872#issuecomment-4339390335
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's because my inodes are 64-bit on big `btrfs` and `SAME_INODE` does something odd there.
