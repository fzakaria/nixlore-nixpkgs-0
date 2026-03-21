From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 21 Mar 2026 10:07:03 +0000
Message-ID: <500971.c4102991802@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4102991802
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge thanks, i hate it... i don't really see why we have to cram eeeeeverything into one file, it looks like quite a mess to be honest.

Apart from the test changes, can you please explain what you are doing there on top of the doctest related changes? i see that there is some host-guest-diff work, but right now it feels like my work is taken over from me and i don't understand your thinking so it makes it difficult to participate in the discussion on how to bring this PR further.
