From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_26, elixir_1_15, elixir_1_16: remove as EOL
Date: Tue, 07 Apr 2026 16:57:49 +0000
Message-ID: <505827.c4200805560@nixpkgs.nixlore.dev>
In-Reply-To: <505827@nixpkgs.nixlore.dev>
References: <505827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505827#issuecomment-4200805560
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the issue. This is a stale dep in their mix.lock. It's unused, so doesn't trigger in their builds, but our mix.nix forces us to build it anyway.
