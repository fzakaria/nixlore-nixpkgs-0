From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Thu, 11 Dec 2025 21:43:21 +0000
Message-ID: <469950.rc2612163206@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2612003838@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2612003838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2612163206
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix

Yes, that's much better, thanks!
From gzip to zstd it improved from 22M -> 21M and ~2.42s -> ~0.59s (crude measurement with `time tar ...` for a single run, user+sys).
