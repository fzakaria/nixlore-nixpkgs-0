From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: remove libgcrypt dependency
Date: Sat, 24 Oct 2026 14:55:06 +0000
Message-ID: <578332.r5638678664@nixpkgs.nixlore.dev>
In-Reply-To: <578332@nixpkgs.nixlore.dev>
References: <578332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578332#pullrequestreview-5638678664
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you.

Your analysis is correct, though note the AFP deprecation was only done in 1.62.0, which is only in staging, not on master, at the moment. But it should still compile fine, just [reject non-anonymous access at runtime](https://github.com/GNOME/gvfs/blob/1c4508545b4814672f43c048b835136606c800cb/daemon/gvfsafpserver.c#L715-L728).

But could you please include the context in the git message so it is not required to look at GitHub. Also please use a stable link for the deprecation `https://gitlab.gnome.org/GNOME/gvfs/-/commit/3d61f25537e004c205bfa749061f2c97f1f2c447`.
