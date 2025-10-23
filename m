From: "bugsbugsbux" <bugsbugsbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Thu, 23 Oct 2025 20:54:34 +0000
Message-ID: <449198.c3439129237@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3439129237
X-GitHub-Login: bugsbugsbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eyJhb

> maybe try updating your system?

not the issue here. I just updated my 25.05 system and it still shows 0.18.2

could this be related to this line in the "wlroots" definition, making it resolve to 0.18 unless specified as "wlroots_0_19" (sway depends on "wlroots")? <https://github.com/NixOS/nixpkgs/blob/7d68200a25c3ebbbc999c7ada39bf7014d3d6f10/pkgs/development/libraries/wlroots/default.nix#L136C8-L137C12>

btw, wlroots_0_19 and wlroots_0_18 are both outdated currently in 25.05: 0.19.0 should be 0.19.1 and 0.18.2 should be 0.18.3
