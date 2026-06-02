From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Tue, 02 Jun 2026 17:38:15 +0000
Message-ID: <504200.c4605291190@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-4605291190
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `__structuredAttrs = true;` works now. Besides the plugins, which are not a blocker, there is only one TODO left.
I don’t think setting `admin.passwordHash` directly in Nix because the hash also contains the used salt. I’ll check how to implement a `passwordHashFile` upstream.
