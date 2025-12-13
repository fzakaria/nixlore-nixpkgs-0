From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Sat, 13 Dec 2025 07:41:01 +0000
Message-ID: <467970.c3649083525@nixpkgs.nixlore.dev>
In-Reply-To: <467970@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#issuecomment-3649083525
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If #462164 isn’t resolved (see all the now side discussions), then it might be better to go with either `#!/bin/sh` or `#!/usr/bin/env bash --posix` to be clear (which from what I can tell, if bash is ran on a `#!/bin/sh` shebang, it automatically goes into POSIX mode). Changing to outright `#!/usr/bin/env bash` would be changing current behavior.
