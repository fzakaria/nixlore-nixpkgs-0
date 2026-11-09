From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: do not start at boot when used as NetworkManager backend
Date: Mon, 09 Nov 2026 23:33:15 +0000
Message-ID: <563952.c6754363429@nixpkgs.nixlore.dev>
In-Reply-To: <563952@nixpkgs.nixlore.dev>
References: <563952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563952#issuecomment-6754363429
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noted. The change you're making here pretty much matches what the ArchWiki recommends, so that's a plus. The change doesn't leak beyond setting `wifi.backend = "iwd"` either, so it seems solid. Approved.
