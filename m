From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: `tailscaled-autoconnect.service` prevents `multi-user.target` from reaching "active" state when server errors
Date: Mon, 22 Sep 2025 11:56:17 +0000
Message-ID: <430756.c3318530400@nixpkgs.nixlore.dev>
In-Reply-To: <430756@nixpkgs.nixlore.dev>
References: <430756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430756#issuecomment-3318530400
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tailscaled-autoconnect.service currently runs forever if tailscaled fails to connect.

This should be resolved now in nixos-unstable after #396399. If not, I would be interested to hear.
