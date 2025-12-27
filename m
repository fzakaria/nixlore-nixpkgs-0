From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sat, 27 Dec 2025 09:43:10 +0000
Message-ID: <427845.r3614271430@nixpkgs.nixlore.dev>
In-Reply-To: <427845@nixpkgs.nixlore.dev>
References: <427845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427845#pullrequestreview-3614271430
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pulling through with the PR! I found one small nit.

Looking at the module again, it could be a good idea to expose `MEDIA_ROOT` as an option in the future. I believe you mentioned that before. Now the `env` variable contains defaults that are hidden from the user. Anyway that's not really relevant to this change.

Happy holidays!
