From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: set __structuredAttrs = true for result package
Date: Tue, 07 Jul 2026 16:10:54 +0000
Message-ID: <539303.c4905881665@nixpkgs.nixlore.dev>
In-Reply-To: <539303@nixpkgs.nixlore.dev>
References: <539303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539303#issuecomment-4905881665
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm basing on the `master` branch to ease `nixpkgs-review` building. Let's see if we could do a full `nixpkgs-review`. If it is not feasible, I'll try a `nixpkgs-review` that builds all the `bundlerEnv`-constructed packages.

After that, I'll change the base branch to `staging`. The feature branch is in fact based on the common ancestor of current `master` and `staging`, so there's no need to rebase.
