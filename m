From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Mon, 15 Dec 2025 14:01:08 +0000
Message-ID: <469437.c3655797125@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3655797125
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit messages are now more detailed. I have changed fetchPnpmDeps to take and merge `nativeBuildInputs`, `impureEnv` and `passthru` args.

This should allow packages to add additional nativeBuildInputs!
