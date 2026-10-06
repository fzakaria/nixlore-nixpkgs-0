From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Tue, 06 Oct 2026 00:22:43 +0000
Message-ID: <565702.rc4190250321@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.297e02573170@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.297e02573170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4190250321
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng

(Observation) There's some mixup of `$arg` and `$1` here, looks like this script is even more broken.
