From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 11 Oct 2025 18:21:08 +0000
Message-ID: <448238.c3393566267@nixpkgs.nixlore.dev>
In-Reply-To: <448238@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#issuecomment-3393566267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have `utils.genJqSecretsReplacementSnippet` in nixpkgs which allows specifying secrets in the normal freeformType options using `._secret = "/path/to/file"` on any option.

Sounds great!



> the LoadCredentials setup is not a part of that script

Do you see a way to change that?
It shouldn't be too hard to make
https://github.com/NixOS/nixpkgs/blob/ed79f4bf13c5784b71ff07aad8357ffee9a16f32/nixos/lib/utils.nix#L362
use `$CREDENTIALS_DIRECTORY`.
