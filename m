From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Sun, 25 Oct 2026 17:15:29 +0000
Message-ID: <576276.rc4371667912@nixpkgs.nixlore.dev>
In-Reply-To: <576276.patch.2373049a061f@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev> <576276.patch.2373049a061f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#discussion_r4371667912
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
> @@ -57,7 +57,7 @@ python312Packages.buildPythonApplication {
>    # Use mathjax from nixpkgs to avoid loading from CDN
>    + ''
>      substituteInPlace apostrophe/preview_converter.py \
> -      --replace-fail "--mathjax" "--mathjax=file://${mathjax}/lib/node_modules/mathjax/tex-chtml-full.js"

Do you known whether we also need to patch the export dialog code?
