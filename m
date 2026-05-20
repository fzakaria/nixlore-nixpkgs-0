From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Wed, 20 May 2026 20:02:17 +0000
Message-ID: <521248.c4502172970@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4502172970
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex I've added a patch to dump the sqlite database from pnpm into sql and re-assemble it during package build to fix the issue of aarch64-darwin and x86_64-linux having different hashes. I've initially left this out as I wanted to test if the non-determinism is fixed without it, but apparently this is also necessary. Or can the sqlite be dropped entirely instead?
