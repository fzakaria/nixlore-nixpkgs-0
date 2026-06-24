From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 24 Jun 2026 15:47:41 +0000
Message-ID: <527621.c4791116230@nixpkgs.nixlore.dev>
In-Reply-To: <527621@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#issuecomment-4791116230
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thank you for working on this!

I just wrote a larger test for this module which tests the entire OIDC flow including an upstream OIDC provider, gets an access token and finally creates a room and sends a message to this room. You can find the test here skowalak/nixpkgs@6cb74438e7103bd27c3924e47a7405dd1c42688f and cherry-pick it into this PR.
