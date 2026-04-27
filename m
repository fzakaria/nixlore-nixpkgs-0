From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: Enable by default
Date: Mon, 27 Apr 2026 20:31:34 +0000
Message-ID: <512584.c4330250517@nixpkgs.nixlore.dev>
In-Reply-To: <512584@nixpkgs.nixlore.dev>
References: <512584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512584#issuecomment-4330250517
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, I think the only thing now is that the commit message does not accurately describe the change anymore.

Maybe we can make it something like "nixos/resolvconf: enable by default" and then in the rest of the commit message we can explain that the previous default could easily cause infrec and that instead we added an assertion and disabled resolvconf where needed in-tree (2 locations).
