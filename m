From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Sat, 20 Dec 2025 10:59:34 +0000
Message-ID: <472380.c3677729600@nixpkgs.nixlore.dev>
In-Reply-To: <472380@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#issuecomment-3677729600
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the CLI tests for Prisma 6 :)

```
prisma-7 prisma-7 4m0s
connect-dev-env ❯ nix build -L .#prisma_7.tests.cli

prisma-7 prisma-7
connect-dev-env ❯ echo $status
0

prisma-7 prisma-7
connect-dev-env ❯ nix build -L .#prisma_6.tests.cli

prisma-7 prisma-7
connect-dev-env ❯ echo $status
0
```

I think this is ready to go now 👍🏻
