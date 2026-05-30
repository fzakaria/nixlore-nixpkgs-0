From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped-2_2: drop pcre
Date: Sat, 30 May 2026 20:46:55 +0000
Message-ID: <525960.c4584649338@nixpkgs.nixlore.dev>
In-Reply-To: <525960@nixpkgs.nixlore.dev>
References: <525960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525960#issuecomment-4584649338
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add a patch to std/pcre with something like {.fatal: "NixOS no longer supports pcre1".}.

Although if it is still technically feasible through nix for an end-user to add their own `pcre` derivation maybe it would be better to use `{.warn.}`?
