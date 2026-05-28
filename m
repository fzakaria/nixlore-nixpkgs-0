From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Thu, 28 May 2026 14:46:43 +0000
Message-ID: <524488.r4382006222@nixpkgs.nixlore.dev>
In-Reply-To: <524488@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#pullrequestreview-4382006222
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There is also the Gamescope leaking `CAP_SYS_NICE` bug, but that could be fixed in its own PR, and probably first submit the patch to Valve.

For the purpose of this PR, this LGTM.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
