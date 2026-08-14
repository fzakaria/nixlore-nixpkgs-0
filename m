From: "AlephCasara" <AlephCasara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepseek-harness: init at 0.1.0-rc.5
Date: Fri, 14 Aug 2026 15:52:32 +0000
Message-ID: <552467.c5295355112@nixpkgs.nixlore.dev>
In-Reply-To: <552467@nixpkgs.nixlore.dev>
References: <552467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467#issuecomment-5295355112
X-GitHub-Login: AlephCasara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — I reworked this to build rc.5 from the corresponding public upstream
source and its pnpm lockfile instead. This removes the downstream-generated
package-lock entirely and uses fetchPnpmDeps/pnpmConfigHook with the upstream
package manager.

I kept rc.5 intentionally because rc.6 is currently published independently as
the npm artifact without a corresponding public source revision/lockfile.
