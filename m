From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deno: Cannot load SQLite
Date: Fri, 07 Aug 2026 18:10:19 +0000
Message-ID: <550181.c5220509590@nixpkgs.nixlore.dev>
In-Reply-To: <550181@nixpkgs.nixlore.dev>
References: <550181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550181#issuecomment-5220509590
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents: `denodrivers/sqlite3` is a community package, not part of the Deno project, so I’m not sure the packaging should be adjusted for issues like this, especially since the package provides `$DENO_SQLITE_PATH` as an escape hatch. That said, I’m also sympathetic to the argument that it’s a common usecase and package.
