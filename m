From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hydra
Date: Mon, 05 Jan 2026 22:14:46 +0000
Message-ID: <476278.c3712270921@nixpkgs.nixlore.dev>
In-Reply-To: <476278@nixpkgs.nixlore.dev>
References: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3712270921
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I also figured out tiledb doesn't appear to depend on libpqxx during this investigation, so I made a PR dropping the dependency. That leaves hydra as the only reverse dependency for libpqxx in nixpkgs.

https://github.com/NixOS/nixpkgs/pull/477298
