From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Sat, 27 Jun 2026 05:08:25 +0000
Message-ID: <535889.c4815342316@nixpkgs.nixlore.dev>
In-Reply-To: <535889@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#issuecomment-4815342316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also what am I supposed to do if there is no new release for the application? Bump electron-builder manually?

`fetchpatch` the commit which updates electron-builder
But actually, I think it's fine if packages that depend on pnpm at build time override its vulnerabilities.
