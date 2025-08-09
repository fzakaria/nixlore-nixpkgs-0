From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/blint: init
Date: Sat, 09 Aug 2025 20:52:52 +0000
Message-ID: <431761.r3103256405@nixpkgs.nixlore.dev>
In-Reply-To: <431761@nixpkgs.nixlore.dev>
References: <431761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431761#pullrequestreview-3103256405
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, @ethancedwards8.

I think we could prefix commits with just the package in name in cases like this, i.e. "blint: init nixos tests" instead of "nixos/tests/blint". With the former, ofborg would build your tests automatically, as the prefix would cause it to evaluate `blint.passthru.tests`.

Reviewed-by: phaer <phaer@users.noreply.github.com>
