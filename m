From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/transmission: doesn't listen for local peer discovery on IPv4
Date: Wed, 05 Aug 2026 16:01:26 +0000
Message-ID: <549497.c5194169818@nixpkgs.nixlore.dev>
In-Reply-To: <549497@nixpkgs.nixlore.dev>
References: <549497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549497#issuecomment-5194169818
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to open a PR to fix it.

I'm reading systemd documentation about these network targets https://systemd.io/NETWORK_ONLINE/ and it seems to suggest that `After=network.target` is useful to ensure that the service is stopped before the network is stopped during shutdown. Do you agree that it is useful for transmission?
