From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtas: fix gcc15 build
Date: Mon, 16 Mar 2026 11:18:05 +0000
Message-ID: <500370.c4066934148@nixpkgs.nixlore.dev>
In-Reply-To: <500370@nixpkgs.nixlore.dev>
References: <500370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500370#issuecomment-4066934148
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, turns out `fetchpatch2` is documented in pkgs/README.md. this package has another patch, but since that one is:

1. out of scope for this PR
2. is going to be removed on the update from 1.4.6 -> 1.4.7 (i intend on opening a PR updating this package soon)

i will only use `fetchpatch2` for this new patch
