From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interlude: 0.7.28.2 -> 0.7.28.9
Date: Thu, 19 Nov 2026 18:24:03 +0000
Message-ID: <584776.rc4633192159@nixpkgs.nixlore.dev>
In-Reply-To: <584776.rc4633003887@nixpkgs.nixlore.dev>
References: <584776@nixpkgs.nixlore.dev> <584776.rc4633003887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584776#discussion_r4633192159
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interlude/package.nix b/pkgs/by-name/in/interlude/package.nix
> @@ -26,46 +29,48 @@ buildDotnetModule {
>      repo = "YAVSRG";
>      tag = "interlude-v${version}";
>      fetchSubmodules = true;
> -    hash = "sha256-39GhnQcp5yaHC2fGnXkjny7e7QphBYih+PUuj3GR6qA=";
> +    hash = "sha256-1MYuP52o5EETc9Fh6tO7h308ftenqOvuvMNkIIZ4tvM=";
>    };
>  
> +  strictDeps = true;

```
fetching dependencies for interlude-0.7.28.9
error: boost::bad_format_string: format-string is ill-formed
```
