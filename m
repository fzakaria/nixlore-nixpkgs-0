From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 4.1.1
Date: Thu, 24 Jul 2025 19:47:58 +0000
Message-ID: <426964.c3114726558@nixpkgs.nixlore.dev>
In-Reply-To: <426964@nixpkgs.nixlore.dev>
References: <426964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426964#issuecomment-3114726558
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, out of curiosity, any reason not to use sdl2-compat at this point over SDL2?

Nope, just forgot that was a thing. I was just going through the libraries it complained about and using `nix-locate` to find the package that had them. I'll try switching it and update the PR if nothing seems off.
