From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.62.1 -> 1.63.0
Date: Wed, 16 Sep 2026 09:07:47 +0000
Message-ID: <563779.rc4024321025@nixpkgs.nixlore.dev>
In-Reply-To: <563779.rc4024200637@nixpkgs.nixlore.dev>
References: <563779@nixpkgs.nixlore.dev> <563779.rc4024200637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563779#discussion_r4024321025
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -31,14 +31,14 @@ in
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "playwright-python";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-E9silyNQtFEPShimuEbWXvg5fgf+vqaiDez+Ri0jDTw=";
> +    hash = "sha256-DHMX7RaySqfy2Xi+Rw4nUg9pYrpxIksjq1JhWfknOaI=";

Thanks for catching this. This hash matched the source downloaded yesterday, but upstream subsequently moved v1.63.0 to [8cb967b](https://github.com/microsoft/playwright-python/commit/8cb967b3e4199bef5ce38e1cf34df1bf79cb8a8d), which changes Docker publishing files. The original source remained cached locally, hiding the mismatch.
