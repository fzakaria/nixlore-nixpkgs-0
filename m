From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Wed, 07 Jan 2026 00:07:23 +0000
Message-ID: <469677.c3716794506@nixpkgs.nixlore.dev>
In-Reply-To: <469677@nixpkgs.nixlore.dev>
References: <469677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469677#issuecomment-3716794506
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening as of latest update (can test via:

```
nix-shell -E 'let pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/2099c1776311e255baffff9e5888a2c44844852e.tar.gz") { config.rocmSupport = true; }; in pkgs.mkShell { packages = [ pkgs.vllm ]; }'
```
)

Does anyone have any workarounds?
