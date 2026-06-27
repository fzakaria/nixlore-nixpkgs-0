From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_8, pnpm_9: mark insecure
Date: Sat, 27 Jun 2026 05:33:33 +0000
Message-ID: <535905.c4815406097@nixpkgs.nixlore.dev>
In-Reply-To: <535905@nixpkgs.nixlore.dev>
References: <535905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535905#issuecomment-4815406097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master just 2 packages depend on pnpm_8, maybe we should work on updating their lockfiles to remove version 8 completely.

For 9 the usage is not so small. It is even mentioned in the docs, so that should at least be updated. 
We should probably use an override to mark the package insecure but to not break all the applications that are using it via vendoring as broken when backporting this.
