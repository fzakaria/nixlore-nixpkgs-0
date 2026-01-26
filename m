From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Mon, 26 Jan 2026 07:46:02 +0000
Message-ID: <483019.c3798268973@nixpkgs.nixlore.dev>
In-Reply-To: <483019@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#issuecomment-3798268973
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the order to make it all work should be:
or-tools: https://github.com/NixOS/nixpkgs/pull/483150
magic-vlsi: https://github.com/NixOS/nixpkgs/pull/483019
librelane: https://github.com/NixOS/nixpkgs/pull/483605
After that I could reevaluate my other pulls, verilator, klayout, abc and the magic update.
