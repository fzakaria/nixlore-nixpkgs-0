From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.configHook: prevent hard linking on file systems without clone support
Date: Wed, 30 Jul 2025 08:59:02 +0000
Message-ID: <429554.c3135425870@nixpkgs.nixlore.dev>
In-Reply-To: <429554@nixpkgs.nixlore.dev>
References: <429554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429554#issuecomment-3135425870
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable. I completely missed the discussion in the issue, but I was theorizing that hard linking is causing modifications to the store that in turn cause cache misses.
