From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.18.3 -> 2.21.0
Date: Mon, 15 Jun 2026 07:07:21 +0000
Message-ID: <531250.c4705390425@nixpkgs.nixlore.dev>
In-Reply-To: <531250@nixpkgs.nixlore.dev>
References: <531250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531250#issuecomment-4705390425
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for reference on `--check` also for myself and other people -> https://nix.dev/manual/nix/2.21/command-ref/nix-store/realise#options

> This option allows you to check whether a derivation is deterministic. It rebuilds the specified derivation and checks whether the result is bitwise-identical with the existing outputs, printing an error if that’s not the case. The outputs of the specified derivation must already exist. When used with -K, if an output path is not identical to the corresponding output from the previous build, the new output path is left in /nix/store/name.check.

But i mostly used it as a easy way to rebuild
