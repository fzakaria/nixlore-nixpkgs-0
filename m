From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sat, 27 Dec 2025 10:01:16 +0000
Message-ID: <427845.c3693877039@nixpkgs.nixlore.dev>
In-Reply-To: <427845@nixpkgs.nixlore.dev>
References: <427845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427845#issuecomment-3693877039
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the module again, it could be a good idea to expose `MEDIA_ROOT` as an option in the future.

I think a `settings`-style interface might be suitable here. I can take a look at this in a future PR :D
