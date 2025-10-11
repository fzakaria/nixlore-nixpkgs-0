From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Sat, 11 Oct 2025 19:16:54 +0000
Message-ID: <451068.c3393602158@nixpkgs.nixlore.dev>
In-Reply-To: <451068@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#issuecomment-3393602158
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libvirt.enable doesn't seem necessary

I see, I say we wait till the full install is complete, *surely the upstream module didn't have it for no reason*. Lets give them the benefit of the doubt.

I've added freerdp, usbutils, and docker compose to the wrapper's path, and have added the NIX_OZONE_WL flags as well (copied verbatim from other uses of the same in nixpkgs).
