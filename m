From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Mon, 29 Sep 2025 16:17:28 +0000
Message-ID: <446033.c3347916463@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#issuecomment-3347916463
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does seem to be the case, I was duped by TAILSCALE_USE_WIP_CODE which is actually [read from the environment variable](https://github.com/tailscale/tsidp/blob/2b9bb90833f5d5d6bedbc9c94f62bc1bb3cda90c/tsidp-server.go#L61C1-L64C3) but it seems the rest are not. I also noticed that there is an upstream flake with a nixos module, I will adapt this to follow that logic but what is the common practice for this? Do we continue with a native nixpkgs module as well? Their module does not have any hardening for example.
