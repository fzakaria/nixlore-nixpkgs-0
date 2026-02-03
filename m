From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Tue, 03 Feb 2026 01:30:57 +0000
Message-ID: <485682.c3838299283@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3838299283
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I found my new warning. It was indeed from my modifications. I am more sure that I successfully solved the issue now.

Good to hear! Thanks for verifying. I'll close this then.

Do we need to backport this? I assume some people might end up evaluating 25.11 with a new enough `nix` to get the warnings.
EDIT: https://github.com/NixOS/nixpkgs/pull/486456
