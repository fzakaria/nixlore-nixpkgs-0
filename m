From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 09:57:15 +0000
Message-ID: <583977.rc4501203707@nixpkgs.nixlore.dev>
In-Reply-To: <583977.rc4501095763@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev> <583977.rc4501095763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#discussion_r4501203707
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix

> While we are at it:
> 
> I am working on building (Non)GNU(-devel) ELPA packages from source and for fetching source reliably we should use a mirror instead of savannah. We can use existing mirrors or we can host our own mirrors. I prefer the latter.

Awesome. Setting up an emacs mirror on GitHub shouldn't be too much trouble, would it? Or were you thinking of hosting it somewhere else?
