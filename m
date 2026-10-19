From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire-module-xrdp: init at 0.2
Date: Mon, 19 Oct 2026 22:21:55 +0000
Message-ID: <566658.c6278657185@nixpkgs.nixlore.dev>
In-Reply-To: <566658@nixpkgs.nixlore.dev>
References: <566658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566658#issuecomment-6278657185
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, reboot helped. Sound appeared.

Some changes for packages definition:

- `rec` in `stdenv` should be replaced with `finalAttrs:`. `version` -> `finalAttrs.version`. There some tendency to avoid `rec` in nixpkgs (#572516, other links inside)
- Looks line `__structuredAttrs = true;` isn't necessary

Both changes tested.
