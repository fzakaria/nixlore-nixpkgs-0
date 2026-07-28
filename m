From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 28 Jul 2026 20:31:21 +0000
Message-ID: <491344.c5109354311@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-5109354311
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced the module-based implementation with a package-only Vortex 2.4.0 build using Node.js 24, pnpm 11, `strictDeps`, and structured attributes. Backported offline OpenAPI generation and omitted four plugins with unreproducible builds. Restricted support to x86_64-linux and requested another review.

AI-assisted edit: OpenCode (Sol-6.1).
