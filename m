From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automake: 1.18.1 -> 1.19
Date: Mon, 21 Sep 2026 02:53:21 +0000
Message-ID: <561937.c5754769620@nixpkgs.nixlore.dev>
In-Reply-To: <561937@nixpkgs.nixlore.dev>
References: <561937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561937#issuecomment-5754769620
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for testing, i've built about half of `firefox-unwrapped`'s closure on x86_64-linux (the first 800-some builds that nix scheduled) and `stdenv` on aarch64-darwin, with no automake-related failures. that has me reasonably convinced that this will probably not explode. that's probably the extent of testing i can do.
