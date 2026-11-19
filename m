From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: fix build with system jemalloc
Date: Thu, 19 Nov 2026 15:17:13 +0000
Message-ID: <589909.c7013293575@nixpkgs.nixlore.dev>
In-Reply-To: <589909@nixpkgs.nixlore.dev>
References: <589909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589909#issuecomment-7013293575
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It didn't pass the integration tests, though, see:

```sh
nix build --no-link --print-out-paths --print-build-logs \
  'github:NixOS/nixpkgs/5f21d12#legacyPackages.x86_64-linux.terminusdb.tests.upstream-integration'
```

I've incorporated your commit into #590492 to supersede this PR.
