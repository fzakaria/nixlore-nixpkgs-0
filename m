From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbcl 2.4.6
Date: Fri, 31 Jul 2026 09:28:04 +0000
Message-ID: <544703.c5141409041@nixpkgs.nixlore.dev>
In-Reply-To: <544703@nixpkgs.nixlore.dev>
References: <544703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544703#issuecomment-5141409041
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put together a minimal repro of the ZFS hang here: https://github.com/jfly/2026-07-31-zfs-deadlock/blob/main/mmap_snake.py, and reported it to OpenZFS here: https://github.com/openzfs/zfs/issues/18135#issuecomment-5141375047.
