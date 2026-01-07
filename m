From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runtimeShellPackage: drop
Date: Wed, 07 Jan 2026 13:36:13 +0000
Message-ID: <474932.c3718933239@nixpkgs.nixlore.dev>
In-Reply-To: <474932@nixpkgs.nixlore.dev>
References: <474932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474932#issuecomment-3718933239
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewing in a personal capacity:

- Second commit message misspells "runtimeShellPackage".
- One advantage of having `runtimeShellPackage` is that without it people might not realise that they should use `bashNonInteractive` instead of just `bash`. WDYT?
