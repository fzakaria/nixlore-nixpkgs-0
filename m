From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hiprompt-gtk: init at 0.10
Date: Sat, 10 Oct 2026 17:19:45 +0000
Message-ID: <572532.c6100166326@nixpkgs.nixlore.dev>
In-Reply-To: <572532@nixpkgs.nixlore.dev>
References: <572532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572532#issuecomment-6100166326
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build for me.

Yes, sorry. The addition of `strictDeps = true;` was not straightforward. Build should be fine now.

Friendly ping to @auchter (since hiprompt-gtk is related to himitsu)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572532`
Commit: `f06493b77afbca250e52accf8cdbe33c2738365a`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- hareThirdParty.hare-adwaita
- hareThirdParty.hare-gi
- hareThirdParty.hare-gtk4-layer-shell
- hiprompt-gtk
