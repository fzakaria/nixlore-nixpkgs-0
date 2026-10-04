From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sun, 04 Oct 2026 21:34:02 +0000
Message-ID: <559244.c5984622518@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5984622518
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what to do about the NvPCR stuff. @nikstur indicated that we need https://github.com/systemd/systemd/pull/43948 for those, and that it's fine for them to be broken. I'm not sure why it's fine for those to be broken, but I'm also not familiar with the measured boot implementation in lanzaboote, so for now I'll just approve this and it can be merged or blocked by someone who knows more.

I think we should at least do something to avoid every user having a degraded state in systemd with 262.
Simply disabling the service, or adding a condition like I suggested above would accomplish that.
