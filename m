From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Thu, 13 Nov 2025 09:00:18 +0000
Message-ID: <460970.rc2522426229@nixpkgs.nixlore.dev>
In-Reply-To: <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev> <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2522426229
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

> This build could also be used to in emacs package generation since it greatly reduces the closure size and it shouldn't introduce any regressions in compilation. If this is accepted then I wish to replace the default emacs package compiler to emacs-small (this is also similar to how Guix handles emacs packages, not using the default pinned emacs but using a minimal build).

Unlike guix which has only one set of elisp packages, each Emacs derivation in Nixpkgs has its own set of elisp packages.

FYI, some elisp packages depend on specific Emacs features.

To proposal a change, you have to provide the motivation and pros and cons compared to current and alternative approaches.  Simply saying guix does this is not enough.  Emacs ecosystem in Nixpkgs and guix are different in many places.
