From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 21 May 2026 17:04:10 +0000
Message-ID: <522703.r4338923191@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#pullrequestreview-4338923191
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Adding a test for this would be nice, it could be the same as in `pkgs/test/pnpm/pnpm_11/default.nix` but with `fetcherVersion = 4`. In my opinion we should keep existing tests (which is only one currently) for older `fetcherVersion`s.
