From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: add modular service and test
Date: Sat, 24 Oct 2026 21:35:07 +0000
Message-ID: <578206.c6389821260@nixpkgs.nixlore.dev>
In-Reply-To: <578206@nixpkgs.nixlore.dev>
References: <578206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578206#issuecomment-6389821260
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default nixpkgs review doesnt run service tests, you have to give it -e nixosTests.vllm for your review to actually run the tests.

Having a small example of how this is supposed to be consumed with multiple instances would be nice.

The example field that you have with a fairly complete config is good.
