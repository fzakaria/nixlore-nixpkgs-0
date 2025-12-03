From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: v4l2loopback with testing kernel
Date: Wed, 03 Dec 2025 05:22:33 +0000
Message-ID: <453831.c3605136183@nixpkgs.nixlore.dev>
In-Reply-To: <453831@nixpkgs.nixlore.dev>
References: <453831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453831#issuecomment-3605136183
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this with `6.18.0-cachyos`, which isn't testing, but it's the same error that the testing kernel build brought up a few weeks ago.

Both [`v4l2_fh_add`](https://docs.kernel.org/driver-api/media/v4l2-fh.html#c.v4l2_fh_add), and [`v4l2_fh_del`](https://docs.kernel.org/driver-api/media/v4l2-fh.html#c.v4l2_fh_del) gained an argument compared to their 6.17 [`v4l2_fh_add`](https://docs.kernel.org/6.17/driver-api/media/v4l2-fh.html#c.v4l2_fh_add) and [`v4l2_fh_del`](https://docs.kernel.org/6.17/driver-api/media/v4l2-fh.html#c.v4l2_fh_del) versions.

I couldn't find a related issue in https://github.com/v4l2loopback/v4l2loopback/issues, but I'm not sure if that's the main issue tracker (it's somewhat active at least)
