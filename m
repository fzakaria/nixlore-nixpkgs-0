From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: 1.0-34-g93b2db9 -> 2.0
Date: Sat, 10 Jan 2026 10:26:16 +0000
Message-ID: <478673.rc2678532635@nixpkgs.nixlore.dev>
In-Reply-To: <478673.patch.78eb85149587@nixpkgs.nixlore.dev>
References: <478673@nixpkgs.nixlore.dev> <478673.patch.78eb85149587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478673#discussion_r2678532635
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linenoise/package.nix b/pkgs/by-name/li/linenoise/package.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "2.0";
>  
>    src = fetchFromGitHub {
>      owner = "antirez";
>      repo = "linenoise";
> -    rev = "1.0-34-g93b2db9";
> -    hash = "sha256-GsrYg16gpjHkkmpCU3yGzqNS/buZl+JoWALLvwzmT4A=";
> +    rev = "2.0";

```suggestion
    tag = finalAttrs.version;
```
