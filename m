From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 12:40:27 +0000
Message-ID: <583977.rc4501754158@nixpkgs.nixlore.dev>
In-Reply-To: <583977.rc4501095763@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev> <583977.rc4501095763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#discussion_r4501754158
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix

> do you want me to send a separate PR that switches the existing patches to https://github.com/emacsmirror/emacs, or is Savannah good enough (noting "normal" users will never hit it, cache.nixos.org will cache the downloaded patch...

As you said, cache.nixos.org will cache those patches (and `src`) so I think it is fine to fetch from savannah in this case.  So no need to change.

> I recently tried bootstrapping nixpkgs with substituters disabled and found out the hard way how useful cache.nixos.org caching sources is

Being able to fetch sources reliably is a hard problem of reproducibility.  And it is getting worse recently thanks to "AI crawlers".

I am wondering why you did that.  Maybe an interesting use case?
