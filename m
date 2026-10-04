From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Sun, 04 Oct 2026 22:32:52 +0000
Message-ID: <565702.rc4179618623@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.297e02573170@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.297e02573170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4179618623
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng

(Observation) this should be `|| continue`, no?
