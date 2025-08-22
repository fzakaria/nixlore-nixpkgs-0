From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 22 Aug 2025 20:31:52 +0000
Message-ID: <435964.rc2294682124@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294682124
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

`fetchfromsavannah` currently is not widely used in Nixpkgs.  However, as I [mentioned][1] before, we, Nixpkgs Emacs ecosystem maintainers, plan to use `fetchfromsavannah` to re-write (non-)GNU (devel-)ELPA package generation for reproducibility.  `fetchfromsavannah` will be used by about 1500 elisp packages after the re-write.  It will be used to fetch tarballs of arbitrary commit of elisp packages in https://cgit.git.savannah.gnu.org/cgit/emacs/nongnu.git/ and https://git.savannah.gnu.org/cgit/emacs/elpa.git/ .

Given this potential use case of `fetchfromsavannah`, do you still think removing it is a good idea?  If so, what is the alternative of `fetchfromsavannah`?

[1]: https://github.com/NixOS/nixpkgs/pull/392142
