From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: the 64-bit client can't start games
Date: Mon, 20 Apr 2026 15:28:05 +0000
Message-ID: <505824.c4282134017@nixpkgs.nixlore.dev>
In-Reply-To: <505824@nixpkgs.nixlore.dev>
References: <505824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505824#issuecomment-4282134017
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce the issue here. Are you on 25.11 or something?

I'm on the latest nixos-unstable. my entire steam module is located here: https://gitlab.com/fazzi/nixohess/-/blob/main/modules/programs/steam.nix?ref_type=heads

the RT3 beta works on the initial switch and restart, but doesn't work on subsequent attempts. Try to switch to the RT3 beta, completely close steam, then re-open it again and it should trigger the issue.

I tested a few games, and every single one I tried failed to launch. This includes CS Source, Geometry Dash, CS2, Ultrakill, and others.
