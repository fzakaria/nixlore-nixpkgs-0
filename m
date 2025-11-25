From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: fix regression when used with TCP sockets
Date: Tue, 25 Nov 2025 13:51:31 +0000
Message-ID: <464614.c3575761131@nixpkgs.nixlore.dev>
In-Reply-To: <464614@nixpkgs.nixlore.dev>
References: <464614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464614#issuecomment-3575761131
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. If you think the multiple TCPAddr use case is important, probably it's also worth filing an issue in upstream ClamAV so it's supported even with socket activation.
