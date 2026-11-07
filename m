From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyreqwest: fix build with system libs
Date: Sat, 07 Nov 2026 21:24:48 +0000
Message-ID: <584288.rc4503800979@nixpkgs.nixlore.dev>
In-Reply-To: <584288.rc4503759813@nixpkgs.nixlore.dev>
References: <584288@nixpkgs.nixlore.dev> <584288.rc4503759813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584288#discussion_r4503800979
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyreqwest/default.nix b/pkgs/development/python-modules/pyreqwest/default.nix
> @@ -16,6 +18,7 @@
>    syrupy,
>    trustme,
>    yarl,
> +  zstd-c,

Ah sorry, I didn't see the previous review comment. I'm not a fan of the zstd-c version personally, yeah, this PR is not the right place to discuss that question
