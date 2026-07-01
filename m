From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xmcl: init at 0.59.1
Date: Wed, 01 Jul 2026 04:53:05 +0000
Message-ID: <537020.c4850364459@nixpkgs.nixlore.dev>
In-Reply-To: <537020@nixpkgs.nixlore.dev>
References: <537020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537020#issuecomment-4850364459
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I encountered issues with jq when fetchPnpmDeps, so I still used the method of building from the already built binary.

If it's possible to build a package from source, we should. What issues were you encountering? It looks like you shouldn't need jq [at all](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/pnpm.section.md) for fetchPnpmDeps
