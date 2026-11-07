From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 11:54:58 +0000
Message-ID: <583977.rc4501595656@nixpkgs.nixlore.dev>
In-Reply-To: <583977.rc4501095763@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev> <583977.rc4501095763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#discussion_r4501595656
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix

The mirror's not completely insecure as long as I get the commit IDs from upstream (which I did)... but I haven't kept up with how secure Git / GitHub are against SHA1 collisions, if a better mirror is available we might as well use it, and using the less secure mirror here would set a bad example.

@jian-lin do you want me to send a separate PR that switches the existing patches to  https://github.com/emacsmirror/emacs, or is Savannah good enough (noting "normal" users will never hit it, cache.nixos.org will cache the downloaded patch... I recently tried bootstrapping nixpkgs with substituters disabled and found out the hard way how useful cache.nixos.org caching sources is)?

(I'll close this PR, and in either case I don't think it makes sense to fetch some patches from Savannah and others from GitHub: let's not switch just new patches.)
