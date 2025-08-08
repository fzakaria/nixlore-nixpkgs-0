From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: 0-unstable-2025-08-01 -> 0-unstable-2025-08-07
Date: Fri, 08 Aug 2025 07:56:57 +0000
Message-ID: <431939.c3166916120@nixpkgs.nixlore.dev>
In-Reply-To: <431939@nixpkgs.nixlore.dev>
References: <431939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431939#issuecomment-3166916120
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds of `opencode` on `x86_64-linux` fail because the Go toolchain cannot compile inside emulated environments (see https://github.com/golang/go/issues/69255).
