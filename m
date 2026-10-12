From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver: 2.4.2 -> 2.4.5
Date: Mon, 12 Oct 2026 21:15:04 +0000
Message-ID: <573332.c6132729994@nixpkgs.nixlore.dev>
In-Reply-To: <573332@nixpkgs.nixlore.dev>
References: <573332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573332#issuecomment-6132729994
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The btcpayserver's `update.sh` script tries to firstly update the `nbxplorer`, then the `btcpayserver`.

+1 to changing the script to update only `btcpayserver` and not `nbxplorer`
+1 to adding `passthru.updateScript`
