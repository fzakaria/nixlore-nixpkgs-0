From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 3.1.0 -> 3.2.0
Date: Fri, 11 Sep 2026 00:23:45 +0000
Message-ID: <561952.c5627414798@nixpkgs.nixlore.dev>
In-Reply-To: <561952@nixpkgs.nixlore.dev>
References: <561952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561952#issuecomment-5627414798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping that running
```bash
pnpm --dir node_modules/.pnpm/sharp@*/node_modules/sharp build
```
in the `buildPhase` would work too but it doesn't.
