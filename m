From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Thu, 20 Aug 2026 13:44:06 +0000
Message-ID: <543347.c5356732506@nixpkgs.nixlore.dev>
In-Reply-To: <543347@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#issuecomment-5356732506
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `nix-update` can already handle this with `updateScript = nix-update-script { extraArgs = [ "--custom-dep=src-misc" ]; };`.

FYI, changing `src` to `fetchgit` was the [first comment][1].  The PR author just "resolved" it for some reason.

[1]: https://github.com/nixos/nixpkgs/pull/543347#discussion_r3609303391
