From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: use a different hammer for the `CF_NOESCAPE` bug
Date: Tue, 02 Sep 2025 18:33:29 +0000
Message-ID: <435148.c3246389991@nixpkgs.nixlore.dev>
In-Reply-To: <435148@nixpkgs.nixlore.dev>
References: <435148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435148#issuecomment-3246389991
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My test build passed. @kfiz, could you try it again and let me know exactly how you were testing?

I’ll let @jian-lin have another look given the new commit too.

Incidentally, I see that nobody has reported that `emacs-macport` currently fails to build on `nixpkgs-unstable` after 5 days. I’m wondering how popular the package is at this point.
