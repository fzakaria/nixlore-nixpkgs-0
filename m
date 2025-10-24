From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waydroid-nftables: init
Date: Fri, 24 Oct 2025 23:02:26 +0000
Message-ID: <455257.r3379137122@nixpkgs.nixlore.dev>
In-Reply-To: <455257@nixpkgs.nixlore.dev>
References: <455257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455257#pullrequestreview-3379137122
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -E '(import ./. {}).waydroid.override { withNftables = true; }'`

in the PR works - and seems to work on my nftables enabled laptop:

`sudo ./result/lib/waydroid/data/scripts/waydroid-net.sh start
vnic is waydroid0`

It even manages to start the ui afterwards :)

Reviewed-by: marcusramberg <marcusramberg@users.noreply.github.com>
