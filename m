From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: 1.0-34-g93b2db9 -> 2.0
Date: Sat, 10 Jan 2026 14:52:26 +0000
Message-ID: <478673.rc2678729394@nixpkgs.nixlore.dev>
In-Reply-To: <478673.patch.78eb85149587@nixpkgs.nixlore.dev>
References: <478673@nixpkgs.nixlore.dev> <478673.patch.78eb85149587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478673#discussion_r2678729394
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linenoise/package.nix b/pkgs/by-name/li/linenoise/package.nix
> @@ -6,15 +6,15 @@
> [...]
> +  version = "2.0";
>  
>    src = fetchFromGitHub {
>      owner = "antirez";
>      repo = "linenoise";
> -    rev = "1.0-34-g93b2db9";
> -    hash = "sha256-GsrYg16gpjHkkmpCU3yGzqNS/buZl+JoWALLvwzmT4A=";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
