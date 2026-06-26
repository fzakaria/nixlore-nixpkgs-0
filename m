From: "Mowerick" <Mowerick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion-electron: init at 2.2.3
Date: Fri, 26 Jun 2026 17:41:33 +0000
Message-ID: <535626.rc3483120072@nixpkgs.nixlore.dev>
In-Reply-To: <535626.rc3482627066@nixpkgs.nixlore.dev>
References: <535626@nixpkgs.nixlore.dev> <535626.rc3482627066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535626#discussion_r3483120072
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-electron/package.nix b/pkgs/by-name/no/notion-electron/package.nix

> Please actually build derivations when you check this "build on X" boxes

Ok this one is on me. I have completley ignored the "1 package failed to build" output of `nixpkgs-review pr 535626` and tested the `notion-electron` already in my path which the `nixpks-review` shell inherited from the parent shell. This gave me a False positive. Fixed now my bad.
