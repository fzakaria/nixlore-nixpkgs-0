From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Tue, 10 Mar 2026 22:02:29 +0000
Message-ID: <434438.c4034744346@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-4034744346
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It fails in a pure shell

So does using `nix-shell --pure -p man` and running `apropos .`. Similarly, running `env -i TERM="$TERM" PATH="$PATH" result/bin/qman` still fails, which means it's not the `PATH` var that matters. I don't know enough about mandb to know what's going on, the only env vars listed in the man page for apropos are things I don't have set.
