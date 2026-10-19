From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper: add font support on darwin
Date: Mon, 19 Oct 2026 15:39:17 +0000
Message-ID: <575847.rc4315796582@nixpkgs.nixlore.dev>
In-Reply-To: <575847.patch.26f19fc0a5dc@nixpkgs.nixlore.dev>
References: <575847@nixpkgs.nixlore.dev> <575847.patch.26f19fc0a5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575847#discussion_r4315796582
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
> @@ -298,7 +298,6 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
>  
>  (define-with-packages-non-batch-ert-test
>      with-packages-fonts-of-requested-packages-are-available
> -  :expected-result (if (eq system-type 'darwin) :failed :passed)

The test uses `xvfb-run` and create a graphical frame on `$DISPLAY`.  Does the test work on darwin?
