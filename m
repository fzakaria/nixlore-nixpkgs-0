From: "clarktsiory" <clarktsiory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.tailscale.serve: cannot configure HTTPS (TLS termination), only plain HTTP/TCP
Date: Sun, 28 Jun 2026 18:42:56 +0000
Message-ID: <530174.c4827041149@nixpkgs.nixlore.dev>
In-Reply-To: <530174@nixpkgs.nixlore.dev>
References: <530174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530174#issuecomment-4827041149
X-GitHub-Login: clarktsiory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, there is a draft PR in the tailscale repo for a new nixos module: https://github.com/tailscale/tailscale/pull/19207.
I don't know where it is heading, how the `serve` API will be evolving (I didn't have a look yet).

@bouk may be interested, to have a look at that, as the author of the serve module
