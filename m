From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: useXkbConfig writes store path, shown at boot password prompt
Date: Wed, 10 Jun 2026 05:46:22 +0000
Message-ID: <529189.c4666955282@nixpkgs.nixlore.dev>
In-Reply-To: <529189@nixpkgs.nixlore.dev>
References: <529189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529189#issuecomment-4666955282
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ok it's plymouth showing that prompt. Yes, probably they need to take the basename of KEYMAP. If we then name the keymap file based on `services.xserver.xkb.layout` (instead of just xkb-console-keymap), the prompt would show something sensible.
