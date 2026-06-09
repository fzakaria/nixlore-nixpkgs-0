From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Tue, 09 Jun 2026 18:23:08 +0000
Message-ID: <527621.r4461342771@nixpkgs.nixlore.dev>
In-Reply-To: <527621@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#pullrequestreview-4461342771
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on the MAS module. Please note that previously the bar for tests was set higher than just "start the service and check the port". See: https://github.com/NixOS/nixpkgs/pull/275057#issuecomment-1861165894

>> Do you mean a simple version test? In case you think of something more complex, can you point me to an example?
> Something like nixos/tests/matrix/synapse.nix, but with MAS instead of builtin authentication.

It's possible that this bar for acceptance has changed in the meantime for others, but from my side I would like to see such tests for this module, including using MAS for authentication of a matrix user.
