From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] fix pkgsMusl.stdenv
Date: Wed, 07 Jan 2026 13:04:29 +0000
Message-ID: <473403.c3718775345@nixpkgs.nixlore.dev>
In-Reply-To: <473403@nixpkgs.nixlore.dev>
References: <473403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473403#issuecomment-3718775345
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://lists.gnu.org/archive/html/which-bugs/2025-04/msg00003.html (for GNU which, not GNU make, but same issue), which @mdaniels5757 posted in #477577 . I'm out of ideas though on how to address it, since it doesn't work like the GNU maintainers intended anymore (but adding a special case for each libc is also not a real option).
