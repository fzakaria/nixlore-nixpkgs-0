From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "emacs: disable native compilation on Darwin"
Date: Fri, 18 Jul 2025 02:34:15 +0000
Message-ID: <425558.rc2214745115@nixpkgs.nixlore.dev>
In-Reply-To: <425558.rc2208586879@nixpkgs.nixlore.dev>
References: <425558@nixpkgs.nixlore.dev> <425558.rc2208586879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425558#discussion_r2214745115
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

At this point I guess we can close this PR? The situation remains spooky, in that we have no idea why things are fixed now. I think https://github.com/reckenrode/ld64/pull/1 will fix things fundamentally but it's unclear when/if that'll happen.
