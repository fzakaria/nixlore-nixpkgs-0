From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: fix guard against generating completions at runtime
Date: Mon, 30 Nov 2026 10:05:14 +0000
Message-ID: <589279.r6110154818@nixpkgs.nixlore.dev>
In-Reply-To: <589279@nixpkgs.nixlore.dev>
References: <589279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589279#pullrequestreview-6110154818
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I wonder whether this whole thing should depend on `generateCompletions`, but we don't necessarily need to fix that here.

Reviewed-by: r-vdp <r-vdp@users.noreply.github.com>
