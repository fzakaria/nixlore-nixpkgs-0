From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bytestring-nums: nix bundle fails: bytestring-nums is broken (GHC 9.x ambiguity error)
Date: Sun, 22 Feb 2026 22:41:31 +0000
Message-ID: <477128.c3941843981@nixpkgs.nixlore.dev>
In-Reply-To: <477128@nixpkgs.nixlore.dev>
References: <477128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477128#issuecomment-3941843981
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bytestring-nums` is no longer a dependency of `arx` as of [0.3.3](https://github.com/solidsnack/arx/releases/tag/0.3.3) (see https://github.com/solidsnack/arx/pull/16) (version in `nixpkgs` is 0.3.2), so `nix bundle` should be fixed by just updating the Haskell package set. I don't know how to do that, so I'll leave it up to the Haskell maintainers.

Obviously this doesn't solve the underlying build errors for `bytestring-nums`, but given that it hasn't been updated in 14 years I reckon it's probably fine to leave it broken.
