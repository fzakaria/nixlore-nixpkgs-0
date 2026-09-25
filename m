From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Fri, 25 Sep 2026 17:03:08 +0000
Message-ID: <563175.rc4106816765@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5320396129@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5320396129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4106816765
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
> @@ -178,6 +187,11 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
>    with-packages-unwrapped-site-start-is-loaded-quietly
>    with-packages-no-jit-native-comp)
>  
> +(define-with-packages-non-batch-ert-test
> +  with-packages-fonts-of-requested-packages-are-available

```suggestion
    with-packages-fonts-of-requested-packages-are-available
```

`define-with-packages-non-batch-ert-test` has `(declare (indent 1))`.
