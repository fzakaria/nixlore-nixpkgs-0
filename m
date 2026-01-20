From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] haskellPackages: stackage LTS 24.26 -> LTS 24.27
Date: Tue, 20 Jan 2026 22:52:22 +0000
Message-ID: <478767.c3775326396@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767#issuecomment-3775326396
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There was a pr to remove bytestring-nums.

Where? I see no such PR.

> Is Arx fixed?

No, it's still marked as broken, and is in fact still broken (along with bytestring-nums). You can check this by checking out the haskell-updates branch and building yourself (with `NIXPKGS_ALLOW_BROKEN=1`).
