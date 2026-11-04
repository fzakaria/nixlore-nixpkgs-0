From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: garage: Add `darwin` to platforms
Date: Wed, 04 Nov 2026 17:24:13 +0000
Message-ID: <583101.c6637309165@nixpkgs.nixlore.dev>
In-Reply-To: <583101@nixpkgs.nixlore.dev>
References: <583101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583101#issuecomment-6637309165
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @MatthewSabre,

this was just recently changed after a nixpkgs-review said it failed to run the tests: https://github.com/NixOS/nixpkgs/pull/578387#issuecomment-6395946116

I also didn't see any successful hydra runs for this. But hydra was timing out at the moment quite a bit. So i might have missed something.

I'm tbh. not really invested in darwin support and don't have the resources to test that properly.
But i would be willing to take a look at a PR that changes this back if a nixpkgs-review passes. :)
