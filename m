From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh_{hpn,gssapi}: 10.0p2 -> 10.1p1
Date: Thu, 09 Oct 2025 12:54:10 +0000
Message-ID: <450199.r3318761416@nixpkgs.nixlore.dev>
In-Reply-To: <450199@nixpkgs.nixlore.dev>
References: <450199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450199#pullrequestreview-3318761416
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see these derivations have `passthru.tests.nixosTests` but sadly that _doesn't_ test that the variant is specified correctly (i.e. with `finalAttrs.finalPackage` or something similar.)

I'm doing a quick exploration into whether this is something that's easy to fix.
