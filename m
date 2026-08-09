From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sun, 09 Aug 2026 11:10:59 +0000
Message-ID: <543239.c5231199569@nixpkgs.nixlore.dev>
In-Reply-To: <543239@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#issuecomment-5231199569
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good that this wasn't merged: while updating to 0.7.5 I noticed cargo would rebuild the binaries several times. I patched that out and reported the issue upstream. The build is now 3-4 times faster. Also, I tweaked the prepatch phase to avoid hardcoding the subcrate versions so that updates are smoother until the issues are handled upstream.
