From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] fetchPnpmDeps: pin SQLite to 3.51.2 to fix hashes broken by the SQLite bump
Date: Sat, 31 Oct 2026 11:26:30 +0000
Message-ID: <580769.c6542766644@nixpkgs.nixlore.dev>
In-Reply-To: <580769@nixpkgs.nixlore.dev>
References: <580769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580769#issuecomment-6542766644
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by rebuilding `n8n.pnpmDeps` for v4 and `deadlock-mod-manager.pnpmDeps` for v3, both use `pnpm_11`.
