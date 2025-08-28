From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: prefer `makeSearchPathOutput` over `symlinkJoin` for `separateDebugInfo`
Date: Thu, 28 Aug 2025 06:55:14 +0000
Message-ID: <437596.c3232184849@nixpkgs.nixlore.dev>
In-Reply-To: <437596@nixpkgs.nixlore.dev>
References: <437596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437596#issuecomment-3232184849
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! The second commit is still doing two different things though — removing `let`/`in` and changing `./.` to `<nixpkgs>`.
