From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: cannot install together with corepack
Date: Fri, 23 Jan 2026 12:16:07 +0000
Message-ID: <482918.c3789977511@nixpkgs.nixlore.dev>
In-Reply-To: <482918@nixpkgs.nixlore.dev>
References: <482918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482918#issuecomment-3789977511
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of workarounds, you can:

- replace `corepack` with `corepack_24`.
- use `lib.hiPrio corepack` to resolve the conflict.

If you have suggestions on how to better support that use-case, that'd be welcome. Maybe we could add a `nodejs.corepack_yarn` and `nodejs.corepack_pnpm` outputs, but given that it won't be a long term solution, I'm not sure it's worth it.
