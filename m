From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Sun, 07 Jun 2026 21:35:47 +0000
Message-ID: <529095.r4445860171@nixpkgs.nixlore.dev>
In-Reply-To: <529095@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#pullrequestreview-4445860171
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still relies on buildgomodule which means we’re relying on the current toolchain to handle the reps. Is this how tinygo expects to be run or does it manage dependencies on its own?

—edit
And will it be a problem when go is updated but not tinygo and now they potentially resolve modules differently?
