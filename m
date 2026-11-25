From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: force common system libs
Date: Wed, 25 Nov 2026 08:03:38 +0000
Message-ID: <592823.c7156559216@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823#issuecomment-7156559216
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What i wonder is: Is there any half-way-decent way to find these automatically? Like, something similar to what we did for rust reading lock files / vendor tarballs, grepping for CGO directives, flagging include directives like `-lcrypto` and `-lssl` in there and then manually see what we need to do to make those happen? This is a good start, but i have trouble believing sqlite, duckdb and zstd are the only things we can/should devendor here.
