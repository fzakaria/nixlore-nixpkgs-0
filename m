From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Sat, 18 Apr 2026 13:36:52 +0000
Message-ID: <510468.rc3105237093@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3095950788@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3095950788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3105237093
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names

> On every Vim plugin update, we check if the current nixpkgs version is newer than what we will update to, and if it is - don't update.

That sounds like a good approach to me.
But we will still need to figure out which plugins have stopped publishing releases, so we don't stop updating them.
