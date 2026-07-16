From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Thu, 16 Jul 2026 22:53:25 +0000
Message-ID: <542443.c4997328377@nixpkgs.nixlore.dev>
In-Reply-To: <542443@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#issuecomment-4997328377
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm recording in this comment some discussions/comments I've had on the matrix channels:

1. [x] I probably want an *escape hatch*, something to skip the hook even if the package is in the input builds. How do I achieve that ? Is there a standard way ?
2. [x] I probably want to pass the arguments in a freeform style in case upstream adds flags
3. [x] A continuation could be a function in `passthru` to build keymaps, with the possibility of declaring the TOML argument directly in `nix`.
4. [X] Write tests.
