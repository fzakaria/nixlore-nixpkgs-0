From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: allow building without systemd
Date: Tue, 04 Aug 2026 17:39:26 +0000
Message-ID: <549158.c5182563233@nixpkgs.nixlore.dev>
In-Reply-To: <549158@nixpkgs.nixlore.dev>
References: <549158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549158#issuecomment-5182563233
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, until I figure out a way to port weston to a non-systemd system (which is unlikely, but would be very funny, so I'll try it), this PR will be on hold. (as I don't think nixpkgs has support for linux systems without `udev`, which is the only systemd component weston depends on)
