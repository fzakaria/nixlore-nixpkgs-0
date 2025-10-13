From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Mon, 13 Oct 2025 13:31:50 +0000
Message-ID: <446033.c3397552743@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#issuecomment-3397552743
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you reshuffle the commits so that it's possible to check out the module init commit without eval errors due to mikeodr not in the maintainers list?

I changed the commit order.

> Also, I don't have the infra to test this at the moment. Are you dogfooding the module in its current form, and verified that it's working as intended (assuming you don't want to deal with writing a nixos test for this)?

Yes I've been running this PR in my own config for quite some time now. I wouldn't have an issue with writing a test for this but since this requires a valid Tailscale auth key I don't know if it is possible. I would be happy to investigate it but I think this can happen in a separate PR.
