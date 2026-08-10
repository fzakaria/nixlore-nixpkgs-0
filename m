From: "keatonhasse" <keatonhasse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Mon, 10 Aug 2026 17:04:51 +0000
Message-ID: <546003.c5243437450@nixpkgs.nixlore.dev>
In-Reply-To: <546003@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#issuecomment-5243437450
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An easier fix should be to just use the `tailscale-online.target` to the systemd service.

[tailscale wait](https://tailscale.com/docs/reference/tailscale-cli#wait)
https://github.com/tailscale/tailscale/commit/30e1231
