From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exclude `networking.stevenblack` hosts from auto-complete
Date: Mon, 02 Nov 2026 04:11:34 +0000
Message-ID: <581759.c6568854322@nixpkgs.nixlore.dev>
In-Reply-To: <581759@nixpkgs.nixlore.dev>
References: <581759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581759#issuecomment-6568854322
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example on messing with the autocomplete entries: `zstyle ':completion:*' hosts ''`. Completely kills all hosts autocomplete. Definitely too strong but the idea here is that you could maybe fine tune it with things like `~/.config/ssh/known_hosts` only instead of `/etc/hosts`.
