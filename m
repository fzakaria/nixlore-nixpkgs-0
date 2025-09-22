From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Mon, 22 Sep 2025 16:15:14 +0000
Message-ID: <445168.c3319981645@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3319981645
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we report this to upstream?

Absolutely yes I think.

> Please fix the case sensitivity issue instead

This would be better. Because it mainly affects the hash  of `src`, I probably need to change `postFetch` to fix it. Do you think I should change it for all systems or just Darwin? If I change it for all systems, it may cause many rebuilds.
