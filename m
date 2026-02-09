From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poezio: 0.14 -> 0.15.1
Date: Mon, 09 Feb 2026 01:25:57 +0000
Message-ID: <484918.rc2780201148@nixpkgs.nixlore.dev>
In-Reply-To: <484918.patch.652ea0400db8@nixpkgs.nixlore.dev>
References: <484918@nixpkgs.nixlore.dev> <484918.patch.652ea0400db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484918#discussion_r2780201148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
> @@ -7,15 +7,15 @@
> [...]
> +  version = "0.15.1";
>    pyproject = true;
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "poezio";
>      repo = "poezio";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
