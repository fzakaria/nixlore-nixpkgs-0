From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Mon, 05 Oct 2026 01:15:41 +0000
Message-ID: <565702.rc4180073079@nixpkgs.nixlore.dev>
In-Reply-To: <565702.rc4179623131@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.rc4179623131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4180073079
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil

I moved empty command handling into the loops and fixed the lack of `shift` here.
