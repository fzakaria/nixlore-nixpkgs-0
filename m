From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: avoid functions in tests array
Date: Sun, 07 Jun 2026 06:13:11 +0000
Message-ID: <528782.c4641625338@nixpkgs.nixlore.dev>
In-Reply-To: <528782@nixpkgs.nixlore.dev>
References: <528782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528782#issuecomment-4641625338
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to test my understanding because I'm not this familiar with the inner workings of nixpkgs helpers like `callPackage`: the magic of `callPackage` adds two extra attributes to the `test` attribute set, right? And that `nix-update` iterates over all `test` attributes, expecting them to be derivations.
