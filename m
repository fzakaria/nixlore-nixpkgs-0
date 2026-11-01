From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/music-assistant: add ports for spotify_connect, improve documentation
Date: Sun, 01 Nov 2026 20:13:38 +0000
Message-ID: <540462.c6563284470@nixpkgs.nixlore.dev>
In-Reply-To: <540462@nixpkgs.nixlore.dev>
References: <540462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540462#issuecomment-6563284470
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why my setup works: my private VLAN accepts connections on all ports (i.e., it's in `networking.firewall.trustedInterfaces`).

Nothing to comment here, I agree this is probably the best solution given upstream's stance, even if not very good security-wise.
