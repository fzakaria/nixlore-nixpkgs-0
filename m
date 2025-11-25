From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Tue, 25 Nov 2025 14:26:07 +0000
Message-ID: <464392.c3575914199@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3575914199
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also reproducible in Hydra with our tests.
Last successful test: https://hydra.nixos.org/build/314090393
First failing test: https://hydra.nixos.org/build/314145796

So far, this narrowed the bisect between `117cc7f94e8072499b0a7aa4c52084fa4e11cc9b` and `050e09e091117c3d7328c7b2b7b577492c43c134`. At the moment, I'm in the middle of building the test for `6672824c7a1399883ec05cebf35acd2ef0192d38`.

Again, my main slowdown here is compiling the world. :/
