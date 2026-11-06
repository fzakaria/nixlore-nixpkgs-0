From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.12.0 -> 2.13.0
Date: Fri, 06 Nov 2026 08:41:32 +0000
Message-ID: <583128.c6680840445@nixpkgs.nixlore.dev>
In-Reply-To: <583128@nixpkgs.nixlore.dev>
References: <583128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583128#issuecomment-6680840445
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version adds /restore endpoint that terminates the server with SIGTERM. Our systemd unit is Restart=on-failure, so it won't come back after restore. We should change it to =always.

Done ;) Thanks!
