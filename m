From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Thu, 11 Dec 2025 22:07:52 +0000
Message-ID: <469950.rc2612230651@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2611998512@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2611998512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2612230651
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix

I'm not sure which part are you commenting on, but I assume it's [this](https://github.com/NixOS/nixpkgs/pull/469950/commits/a3a0e8c130304e96c268f2fcb9727aeeaad9b081#diff-6e8979e0ba0522978f55fa9210b0fabc1992963d29dbe95296dd00fdab4c8d62R149).
Yes, it adds some time (~0.35s for me), but since we are planning to deprecate old versions after a while, I tried to keep it simple rather than optimize it. Turns out it's not complicated to fix it, done.
