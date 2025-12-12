From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-verity-store: expose data corruption on xhci
Date: Fri, 12 Dec 2025 02:10:07 +0000
Message-ID: <469968.c3644593795@nixpkgs.nixlore.dev>
In-Reply-To: <469968@nixpkgs.nixlore.dev>
References: <469968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469968#issuecomment-3644593795
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm observing it on real hardware as well (2 different laptops and a desktop). Tried multiple USB drives. I was convinced at first it was an hardware failure.

Like I said, I'm fairly convinced this is a kernel issue. But I'm puzzled by the bug, and I'm kind of fishing for ideas ^^ and trying to make sure I'm not missing something obvious.

Introducing a FS layer in between the dm-verity and the xhci (like an iso9660) fixes/hides the issue.
