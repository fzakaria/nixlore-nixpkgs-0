From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper: add font support on darwin
Date: Mon, 19 Oct 2026 18:03:04 +0000
Message-ID: <575847.rc4317125905@nixpkgs.nixlore.dev>
In-Reply-To: <575847.rc4315796582@nixpkgs.nixlore.dev>
References: <575847@nixpkgs.nixlore.dev> <575847.rc4315796582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575847#discussion_r4317125905
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
> @@ -298,7 +298,6 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
>  
>  (define-with-packages-non-batch-ert-test
>      with-packages-fonts-of-requested-packages-are-available
> -  :expected-result (if (eq system-type 'darwin) :failed :passed)

Yeah, no it doesn't, i was researching it a bit more, it needs to be an x11 application, updated it, I'll see if I can find an alternative
