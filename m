From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: fix testScript eval for functions without elipsis
Date: Fri, 20 Mar 2026 19:36:17 +0000
Message-ID: <501599.c4100546816@nixpkgs.nixlore.dev>
In-Reply-To: <501599@nixpkgs.nixlore.dev>
References: <501599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501599#issuecomment-4100546816
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't discern `{ nodes }:` from `{ nodes, ... }:`, so a warning is not possible.
- https://github.com/NixOS/nix/issues/10350

Fixing 9 tests and letting out of tree users fix it for themselves without any hint whatsoever is the only other option, it seems. I don't think that's preferable.
