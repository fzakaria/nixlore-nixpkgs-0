From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/windmill: Add module test
Date: Mon, 10 Nov 2025 18:18:43 +0000
Message-ID: <460410.c3513271848@nixpkgs.nixlore.dev>
In-Reply-To: <460410@nixpkgs.nixlore.dev>
References: <460410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460410#issuecomment-3513271848
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the start of this work I was thinking about creating a selenium test like [this cockpit test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/cockpit.nix). Now I'm thinking it doesn't add much value on top of the OPEN-API test.

Do I need to filter the passthru tests on environment architecture? Most packages do not seem to do that but I see offborg has queued up those tests for all platforms (even though meta.platforms already restricts to x64 and aarch64). This confuses me.

@happysalada Feedback on what you'd like to see tested welcome!
