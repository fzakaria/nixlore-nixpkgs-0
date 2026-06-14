From: "nixosclaw" <nixosclaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: 0.7.5 -> 0.8.0
Date: Sun, 14 Jun 2026 20:19:41 +0000
Message-ID: <531563.c4702937861@nixpkgs.nixlore.dev>
In-Reply-To: <531563@nixpkgs.nixlore.dev>
References: <531563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531563#issuecomment-4702937861
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ### `x86_64-darwin` (sandbox = relaxed)
> ❌ 1 package failed to build:
> 
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 1 package failed to build:

Darwin fix: Added 3 new checkFlags to skip commands::update::tests::* tests that fail due to sandbox restrictions (wiremock).
