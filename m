From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bumble: 0.0.234 -> 0.0.236
Date: Wed, 28 Oct 2026 18:44:50 +0000
Message-ID: <579927.c6477596385@nixpkgs.nixlore.dev>
In-Reply-To: <579927@nixpkgs.nixlore.dev>
References: <579927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579927#issuecomment-6477596385
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, though it doesn't fail on on aarch64-darwin. I guess we should disable `test_resync_fails_when_the_reset_is_not_answered` on aarch64-linux?
