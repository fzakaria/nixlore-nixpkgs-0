From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sat, 04 Jul 2026 10:14:53 +0000
Message-ID: <491344.c4881585009@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-4881585009
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this earlier revision to Vortex 2.2.0 and migrated from Yarn to pnpm/Nx. Replaced the custom lockfile merge and .NET build machinery with `fetchPnpmDeps`, `pnpmConfigHook`, and the prebuilt FOMOD dependency. The pnpm dependency hash was still pending at this revision.

AI-assisted edit: OpenCode (Sol-6.1).
