From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 16:21:25 +0000
Message-ID: <563175.rc4303445682@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303445682
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
> @@ -170,6 +170,102 @@ Set this variable before running related tests.")
>        (should find-function-C-source-directory)
>        (should (cdr (find-function-noselect function-to-find))))))
>  
> +(defun with-packages--check-xdg-data-dirs (original site-data)

Any reason why some test changes, such as this, are in commit "emacs/wrapper: add support for fonts in Linux" while other test changes are in commit "emacs/tests: add font availability test for requested packages"?

(BTW, personally I would put implementation, tests and release notes in one commit.  I agree that it also makes sense to put tests into a separate commit.)
