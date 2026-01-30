From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: Revert nvidia container runtime to fix broken `--gpus all` support on NixOS 25.11
Date: Fri, 30 Jan 2026 13:54:15 +0000
Message-ID: <485166.c3823882987@nixpkgs.nixlore.dev>
In-Reply-To: <485166@nixpkgs.nixlore.dev>
References: <485166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485166#issuecomment-3823882987
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @talyz for the initial revert PR!

Besides @ocharles comment, as @martinholters mentions, `--disable-hook` flag for `cdi generate` was introduced in v1.18.0, so we need to revert that too in this release branch.
