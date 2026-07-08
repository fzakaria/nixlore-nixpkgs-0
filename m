From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamtype: 0.9.1 -> 0.9.2
Date: Wed, 08 Jul 2026 20:18:59 +0000
Message-ID: <539655.c4918854846@nixpkgs.nixlore.dev>
In-Reply-To: <539655@nixpkgs.nixlore.dev>
References: <539655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539655#issuecomment-4918854846
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the reason is we are building the release binary while the test is trying to execute the debug one?

Yeah that's how I understood it too. I was thinking, it might be possible to build debug to run the tests and build release as the binary to copy to nix store. However, I don't know whether that's possible nor whether it is reasonable.
