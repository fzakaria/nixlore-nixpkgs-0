From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: only expose unit tests in passthru
Date: Thu, 07 May 2026 11:35:21 +0000
Message-ID: <516804.c4396746023@nixpkgs.nixlore.dev>
In-Reply-To: <516804@nixpkgs.nixlore.dev>
References: <516804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516804#issuecomment-4396746023
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other thing: should we remove the `tests.version-test`? We already do the same in the `installCheckPhase`? And/or should we replace the `installCheckPhase` with `versionCheckHook`?

Edit: I address this in https://github.com/NixOS/nixpkgs/pull/519334.
