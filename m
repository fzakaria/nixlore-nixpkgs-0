From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests/cosmic: test more GUI packages
Date: Thu, 11 Dec 2025 11:25:22 +0000
Message-ID: <468715.c3641472210@nixpkgs.nixlore.dev>
In-Reply-To: <468715@nixpkgs.nixlore.dev>
References: <468715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468715#issuecomment-3641472210
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where are the results of any of these test working or is this a local test only?

Sorry about that. These tests are a bit different than a typical Nix derivation. The build phase is the phase when the VM runs. If there are any problems in test (apps crashing, compositor not launching, etc), the VM exits erroneously and the build fails. `$out/` is an empty directory. So, as long as the test can be built, everything is working fine.
