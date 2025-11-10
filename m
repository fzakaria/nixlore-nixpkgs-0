From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: neovim and various plugins no longer build with nix 2.24.15
Date: Mon, 10 Nov 2025 10:11:37 +0000
Message-ID: <459461.c3510627967@nixpkgs.nixlore.dev>
In-Reply-To: <459461@nixpkgs.nixlore.dev>
References: <459461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459461#issuecomment-3510627967
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `--store`.

Uh, after making a recursive file diff which showed no file difference between stores I restarted nix-daemon and then it worked! So I guess there was some internal corruption - damn. Very peculiar in that it only hit some derivations but very systematically and `git bisect` quite clearly pointing to a relevant diff.

Sorry for the noise and thanks again for the feedback!
