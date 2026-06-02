From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Tue, 02 Jun 2026 18:05:21 +0000
Message-ID: <509954.c4605612878@nixpkgs.nixlore.dev>
In-Reply-To: <509954@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#issuecomment-4605612878
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally like using the included `filepath:` format in the `settings` option over declaring `environmentFiles` now that I'm aware of it.

Yeah I agree with that, I just wanted to have a way to declare env variables outside the Unpackerr config in case there `is` some edge case that only works on the Nix/systemd level. But as you demonstrated there is a way (that I was unaware of) to do it without a separate `environmentFiles` option in the Nix service.

So it seems the only thing left to discuss is should the Nix service file differ from the upstream one (Type, UMask, WorkingDirectory).
