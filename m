From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: 0.4.2 -> 0.5.3
Date: Wed, 22 Oct 2025 17:10:42 +0000
Message-ID: <436031.c3433375743@nixpkgs.nixlore.dev>
In-Reply-To: <436031@nixpkgs.nixlore.dev>
References: <436031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436031#issuecomment-3433375743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it a good idea to perform a reindex every time? I'm not sure if reindexing is an expensive operation

PostgreSQL startup definitely took a bit longer on my instance.
But we don't know what version of vectorchord was installed previously.
Upstream's `updateVectorExtension()` doesn't seem to check for an updated vectorchord either.
