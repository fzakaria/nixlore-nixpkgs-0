From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: replace fetchFromSavannah with mirror
Date: Wed, 03 Sep 2025 00:00:44 +0000
Message-ID: <437637.c3247182201@nixpkgs.nixlore.dev>
In-Reply-To: <437637@nixpkgs.nixlore.dev>
References: <437637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437637#issuecomment-3247182201
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it intentional that srcRepo now defaults to false rather than true? 

Yes.  The default value reflects the need of `emacs`, `emacs-nox`, `emacs-gtk3` and `emacs-pgtk` in Nixpkgs.

> FWIW, I am unconvinced that avoiding the autoreconfHook/texinfo dependencies is worth the complexity here. autoreconfHook is generally nice, as it avoids relying on outdated blobs from tarballs.

I think `srcRepo` exists because we closely follow upstream installation instructions for [release tarballs][1] and [source repo][2].

[1]: https://github.com/emacs-mirror/emacs/blob/master/INSTALL
[2]: https://github.com/emacs-mirror/emacs/blob/master/INSTALL.REPO
