From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: backport some security fixes
Date: Thu, 04 Jun 2026 11:04:41 +0000
Message-ID: <490717.c4621548466@nixpkgs.nixlore.dev>
In-Reply-To: <490717@nixpkgs.nixlore.dev>
References: <490717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490717#issuecomment-4621548466
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais do we need https://github.com/vda-linux/busybox_mirror/commit/599f5dd8fac390c18b79cba4c14c334957605dae as well, or did this land elsewhere in the meantime?

I got a report of being unable to unpack tarballs with symlinks (nixpkgs tarballs) with busybox, on 25.11 and 26.05.
