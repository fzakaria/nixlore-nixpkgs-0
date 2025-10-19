From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.12.0 -> 1.13.0
Date: Sun, 19 Oct 2025 21:33:47 +0000
Message-ID: <447248.c3419974997@nixpkgs.nixlore.dev>
In-Reply-To: <447248@nixpkgs.nixlore.dev>
References: <447248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447248#issuecomment-3419974997
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI OTP 28 is now the nixpkgs default. Version 27 won't be removed for a couple years, or until version 30 is released.

We could always move this package to beam-modules if it makes sense, allowing for access to all supported erlang versions. People can also override the input, but they'd need to build gleam themselves.
