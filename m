From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: use a different hammer for the `CF_NOESCAPE` bug
Date: Wed, 03 Sep 2025 05:47:04 +0000
Message-ID: <435148.c3247768922@nixpkgs.nixlore.dev>
In-Reply-To: <435148@nixpkgs.nixlore.dev>
References: <435148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435148#issuecomment-3247768922
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should check whether @juuyokka is still interested in working on #393512, as it seems like the `emacs-macport` package may become a maintenance burden if it stays on an old version indefinitely.

@emilazy agree. I think in the meantime we should switch to the fork that is already mentioned there https://github.com/jdtsmith/emacs-mac until it is clear what happens to the original package. I've been test driving it and it seems quite stable to me. I can send a new PR that is based on #393512.
