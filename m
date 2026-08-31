From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 7.2-rc7 -> 7.3-rc1
Date: Mon, 31 Aug 2026 10:29:29 +0000
Message-ID: <558246.c5477047748@nixpkgs.nixlore.dev>
In-Reply-To: <558246@nixpkgs.nixlore.dev>
References: <558246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558246#issuecomment-5477047748
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No runtime overhead by itself best I can tell. Two module params `pb_side_load` and `pb_actions_ms` become settable, but keep their default values. Debug logging off unless enabled as well.

Successfully built and booted with `AMD_PMF_UTIL_SUPPORT` and `AMD_PMF_DEBUG` both on. Added both to the commit.

fix for AMD_PMF_UTIL_SUPPORT=y, AMD_PMF_DEBUG=n is in kernel mail already: https://lore.kernel.org/all/20260831114346.2041361-1-pfalcato@suse.de/
