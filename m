From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Sun, 07 Jun 2026 12:15:28 +0000
Message-ID: <528561.c4642496673@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4642496673
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that reminded me of something... since you mentioned vscode -- a similar problem has happened before and one had to delete some mesa files to make it work. I don't remember the details, but running `rm -rf ~/.cache/mesa_shader_cache/*` fixed it for me! 😸  (at least for kitty)

OK, sorry. That did not work / worked only once... now it is back.
