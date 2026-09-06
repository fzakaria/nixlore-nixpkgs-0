From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-shell: 1.5.3 -> 1.6.1
Date: Sun, 06 Sep 2026 00:46:51 +0000
Message-ID: <559755.c5555878280@nixpkgs.nixlore.dev>
In-Reply-To: <559755@nixpkgs.nixlore.dev>
References: <559755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559755#issuecomment-5555878280
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the `postPatch`, I'm not sure if we just want to do just a chmod on the whole quickshell folder in `preBuild` instead

I think it would be better than having to hack in the Makefile with a replace.


Also it seems like `dgop` and `wtype` got removed as a direct dependency, so the options can indeed be removed.
https://github.com/AvengeMedia/DankMaterialShell/commit/da664565b1e17ddf9ec763581bb940fbd80861b4
https://github.com/AvengeMedia/DankMaterialShell/commit/fd99558ce509ae31f55b8c82a4dfa6a16d1bbcae
