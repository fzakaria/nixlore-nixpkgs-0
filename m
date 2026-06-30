From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/searx: fix config file locations, modernize and harden service
Date: Tue, 30 Jun 2026 21:23:41 +0000
Message-ID: <450453.c4848035616@nixpkgs.nixlore.dev>
In-Reply-To: <450453@nixpkgs.nixlore.dev>
References: <450453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450453#issuecomment-4848035616
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this breaks unix sockets if you place them in `/run/searx` and don't use redis or uWSGI. I can just override the service, not a big issue, just thought I'd mention it.
