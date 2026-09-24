From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 19:32:17 +0000
Message-ID: <563175.rc4097645593@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5308965946@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5308965946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097645593
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
> @@ -153,6 +155,12 @@ Return test result, a list of values.  Each is non-nil if the test passes."
>                                        nil
>                                        t)))))))
>  
> +(defun with-packages-fonts-of-requested-packages-are-available ()
> +  (let ((frame (make-frame-on-display (getenv "DISPLAY"))))

```suggestion
  (let ((graphical-frame (make-frame-on-display (getenv "DISPLAY"))))
```
