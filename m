From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.replaceElemAt: init
Date: Fri, 09 Jan 2026 09:24:13 +0000
Message-ID: <477775.rc2675449669@nixpkgs.nixlore.dev>
In-Reply-To: <477775.rc2675335251@nixpkgs.nixlore.dev>
References: <477775@nixpkgs.nixlore.dev> <477775.rc2675335251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477775#discussion_r2675449669
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -2019,4 +2019,42 @@ rec {
> [...]
> +    ```nix
> +    lib.replaceElemAt` [1 2 3] 0 "a"
> +    => ["a" 2 3]
> +    ```
> +
> +    :::
> +  */
> +  replaceElemAt =

Updated. I used `lib.assertMsg` just as `lists.last` does.
