From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Thu, 02 Apr 2026 22:51:22 +0000
Message-ID: <503933.rc3030718522@nixpkgs.nixlore.dev>
In-Reply-To: <503933.patch.0732ea4fd6a1@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.patch.0732ea4fd6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3030718522
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -58,9 +54,15 @@ python.pkgs.buildPythonApplication rec {
>        ffprobe = "${lib.getBin ffmpeg_7-headless}/bin/ffprobe";
>      })
>  
> +    # Look up librespot from PATH at runtime

Wrong comment

```suggestion
    # Look up ariacast from PATH at runtime
```
