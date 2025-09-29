From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Mon, 29 Sep 2025 15:31:55 +0000
Message-ID: <446033.c3347675890@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#issuecomment-3347675890
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it looks like those environment variables are only used by docker entrypoint, not by the actual service (which is configured via cli flags)
https://github.com/tailscale/tsidp/blob/2b9bb90833f5d5d6bedbc9c94f62bc1bb3cda90c/scripts/docker/run.sh
