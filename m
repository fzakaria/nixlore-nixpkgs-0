From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 17 Sep 2025 15:00:49 +0000
Message-ID: <435964.rc2355837756@nixpkgs.nixlore.dev>
In-Reply-To: <435964.rc2294682124@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.rc2294682124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2355837756
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

> I think the Emacs team then can have their own internal `fetchFromSavannah` equivalent that they use for elisp package generation

I think we all agree that `fetchFromSavannah` should only be used when necessary.  What we do not agree is how to achieve this goal.  Instead of removing `fetchFromSavannah` and then re-introducing it somewhere else, I propose keeping `fetchFromSavannah` and modifying its doc to tell users to only use it when necessary.  Sharing is good and vendoring is bad.
