From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Sun, 15 Mar 2026 14:57:53 +0000
Message-ID: <500021.c4063169201@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4063169201
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's not blocked on size for now for a full rocm-systems clone at 600MiB, rocm-libaries is at 12G which would cause it to fail on hydra. No telling what will happen in future bumps.

The rocm-systems shared folder is only 4M, most space is project specific so sparse checkouts should still work well there.  

I guess it's nicer having only one sha to update but my sense of AMD doom is firing over expecting it to become infeasible in a future bump due to size.
