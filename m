From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: convert to alias
Date: Thu, 28 May 2026 11:14:44 +0000
Message-ID: <522535.r4380431488@nixpkgs.nixlore.dev>
In-Reply-To: <522535@nixpkgs.nixlore.dev>
References: <522535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522535#pullrequestreview-4380431488
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree encouraging people to use pinned pnpm versions, but how does moving it from `all-packages.nix` to `aliases.nix` help with this?

On this PR I replaced `pnpm_11` with `pnpm` for `autobrr` and it was building just like before. Doesn't this only apply to 3rd party nixpkgs imports which disable aliases?
