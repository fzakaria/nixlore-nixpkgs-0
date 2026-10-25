From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Sun, 25 Oct 2026 17:24:03 +0000
Message-ID: <576276.rc4371698294@nixpkgs.nixlore.dev>
In-Reply-To: <576276.rc4371667912@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev> <576276.rc4371667912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#discussion_r4371698294
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
> @@ -57,7 +57,7 @@ python312Packages.buildPythonApplication {
>    # Use mathjax from nixpkgs to avoid loading from CDN
>    + ''
>      substituteInPlace apostrophe/preview_converter.py \
> -      --replace-fail "--mathjax" "--mathjax=file://${mathjax}/lib/node_modules/mathjax/tex-chtml-full.js"

Good point!

I Just exported to HTML and PDF (found the pandoc error as well then…) with a [mathjax snippet I found](https://www.stderr.nl/Blog/Blog/MathJaxInMarkdown.html).

`    $$a^2 + b^2 = c^2$$`

HTML worked fine, produced mathjax. I guess we are fine there.
