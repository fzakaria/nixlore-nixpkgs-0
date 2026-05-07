From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: skip failing test on hydra
Date: Thu, 07 May 2026 13:33:45 +0000
Message-ID: <512137.c4397570413@nixpkgs.nixlore.dev>
In-Reply-To: <512137@nixpkgs.nixlore.dev>
References: <512137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512137#issuecomment-4397570413
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Over the last weeks, I have seen quite some build failures. But most were about memory management/assertions or something like that. Only very infrequently, this specific test or another in `uv_compat::tests` fails.
With https://github.com/NixOS/nixpkgs/pull/516804/, test failures don't break the build anymore. We don't need this PR in turn.
