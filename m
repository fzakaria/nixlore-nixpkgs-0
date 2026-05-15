From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: always emit niri.service override as drop-in
Date: Fri, 15 May 2026 14:25:33 +0000
Message-ID: <520403.c4460598404@nixpkgs.nixlore.dev>
In-Reply-To: <520403@nixpkgs.nixlore.dev>
References: <520403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520403#issuecomment-4460598404
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can still have this oneline fix too since we rely on this being a dropin in any case, so it makes sense to be explicit about it.

But of course it would also be a good idea to fix this upstream at the same time.
