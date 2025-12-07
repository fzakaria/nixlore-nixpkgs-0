From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.literalExpression: tag generated code blocks with `nix`, add usage example and describe function arg; lib.literalCode: init
Date: Sun, 07 Dec 2025 15:50:31 +0000
Message-ID: <467878.rc2596398384@nixpkgs.nixlore.dev>
In-Reply-To: <467878.rc2592021757@nixpkgs.nixlore.dev>
References: <467878@nixpkgs.nixlore.dev> <467878.rc2592021757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467878#discussion_r2596398384
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -688,6 +688,34 @@ rec {
> [...]
> +
> +    If you wish to render Nix code, please see `literalExpression`.
> +
> +    # Inputs
> +
> +    `info`
> +
> +    : 1\. Function argument.

Ah, I see, sorry, mistakenly had assumed it was some form of convention after seeing it used with `lib.literalExpression` - added a fix for that one to this PR too while I was there.
