From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sun, 18 Oct 2026 00:21:38 +0000
Message-ID: <563175.rc4305107893@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4303445682@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4303445682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4305107893
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
> @@ -170,6 +170,102 @@ Set this variable before running related tests.")
>        (should find-function-C-source-directory)
>        (should (cdr (find-function-noselect function-to-find))))))
>  
> +(defun with-packages--check-xdg-data-dirs (original site-data)

I originally made it separate, but I forgot about the regression tests for unsetting FONTCONFIG_FILE and XDG_DATA_DIRS, so I rebased and put them on the same commit as the implementation, i am going to fix it
