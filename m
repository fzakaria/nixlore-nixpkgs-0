From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: convert commandLineArgs usage from warning to throw
Date: Tue, 06 Oct 2026 14:02:29 +0000
Message-ID: <570229.rc4196218642@nixpkgs.nixlore.dev>
In-Reply-To: <570229.rc4180166040@nixpkgs.nixlore.dev>
References: <570229@nixpkgs.nixlore.dev> <570229.rc4180166040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570229#discussion_r4196218642
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -28,7 +28,7 @@
>  
>    withAppleEmojis ? false,
>  }:
> -assert lib.warnIf (commandLineArgs != "")
> +assert lib.throwIf (commandLineArgs != "")
>    "`commandLineArgs` has been deprecated and will be removed in the future. Consider creating a wrapper script or a desktop entry with your desired flags."

Maybe:

```suggestion
  "`commandLineArgs` has been removed. Consider creating a wrapper script or a desktop entry with your desired flags."
```
