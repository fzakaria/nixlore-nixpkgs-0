From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Wed, 30 Sep 2026 02:41:03 +0000
Message-ID: <559742.c5903010058@nixpkgs.nixlore.dev>
In-Reply-To: <559742@nixpkgs.nixlore.dev>
References: <559742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742#issuecomment-5903010058
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 — all suggestions are addressed, CI is green.

One change you didn't ask for, so it isn't a surprise: I also wrapped `${x.drv}` in `lib.escapeShellArg` on the `ln -sn` line. The model file name is user-controlled and can contain shell metacharacters, and the adjacent argument was already escaped.
