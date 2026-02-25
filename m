From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Wed, 25 Feb 2026 06:20:25 +0000
Message-ID: <491451.c3957107633@nixpkgs.nixlore.dev>
In-Reply-To: <491451@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#issuecomment-3957107633
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol @rebmit updated with the latest feedback, confirmed it runs on my aarch64-darwin system

Tested on aarch64-darwin, but not sure why a shell wrapper is being used.

```
❯ file ./result/bin/zotero
./result/bin/zotero: a  /nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash -e script text executable, ASCII text
```
