From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.39.6 -> 2.46.6
Date: Thu, 05 Nov 2026 19:45:28 +0000
Message-ID: <583675.c6667611662@nixpkgs.nixlore.dev>
In-Reply-To: <583675@nixpkgs.nixlore.dev>
References: <583675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583675#issuecomment-6667611662
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, during the run of `NIXPKGS_ALLOW_UNFREE=1 nix build .#n8n.tests --impure` the tests timed out due to the startup error of n8n: `Cannot find module 'zod',`
With updated pnpm up to 12.18.0 - everything is fine. I suppose, we have to wait for the #583739 to be merged, after that, update of n8n with updated pnpm should be fine
