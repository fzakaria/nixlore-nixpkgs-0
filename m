From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: 1.21.1-unstable-2026-01-10 -> 1.21.1-unstable-2026-01-30
Date: Sun, 01 Feb 2026 02:39:05 +0000
Message-ID: <485585.c3830137453@nixpkgs.nixlore.dev>
In-Reply-To: <485585@nixpkgs.nixlore.dev>
References: <485585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485585#issuecomment-3830137453
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

netboots on QEMU, haven't tested on Xen but the firmware seems very similar to the earlier versions so it should be fine(TM)

A nixpkgs-review is pretty pointless since most of the reverse dependency path depends on the firmware, not on any libraries that may cause build failures
