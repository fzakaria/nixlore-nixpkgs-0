From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Tue, 24 Mar 2026 20:33:05 +0000
Message-ID: <500782.c4121180437@nixpkgs.nixlore.dev>
In-Reply-To: <500782@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#issuecomment-4121180437
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pressed the "approve" button a bit too eagerly there.
The package doesn't build right now, because the src is still on the old jellyseerr 2.7.3 commit, but the pnpm version is already bumped for what seerr 3.x needs.
We should probably update to seerr 3.1.0 right away, as "seerr 2.7.3" doesn't even really exist
