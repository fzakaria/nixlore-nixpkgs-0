From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Mon, 13 Oct 2025 13:52:29 +0000
Message-ID: <446033.c3397631158@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#issuecomment-3397631158
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes I've been running this PR in my own config for quite some time now.

:+1:

> I wouldn't have an issue with writing a test for this but since this requires a valid Tailscale auth key I don't know if it is possible.

Yeah, I suppose it would have to involve multiple parts, including a working headscale <-> tailscale connection, and then tsidp and some random service on top of that.

> I would be happy to investigate it but I think this can happen in a separate PR.

Sounds reasonable, as long as it's smokechecked somewhere before merge it's probably fine for now.
