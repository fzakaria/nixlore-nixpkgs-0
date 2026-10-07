From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Wed, 07 Oct 2026 19:40:42 +0000
Message-ID: <565702.rc4211193291@nixpkgs.nixlore.dev>
In-Reply-To: <565702.rc4190250321@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.rc4190250321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4211193291
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng

Tests are added. `tiffutil` should be able to do everything the upstream binary does. `copypng` works more in spirit. I don’t convert them to the iPhone-optimized format, but that’s deprecated, and regular PNGs work fine.
