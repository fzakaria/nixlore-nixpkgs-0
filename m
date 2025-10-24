From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Fri, 24 Oct 2025 21:50:09 +0000
Message-ID: <451380.rc2462091051@nixpkgs.nixlore.dev>
In-Reply-To: <451380.patch.969bd4539c2c@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.patch.969bd4539c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2462091051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -74,9 +52,9 @@ python3Packages.buildPythonApplication rec {
>  
>    meta = {
>      description = "Linux app for streaming music from YouTube";
> -    longDescription = "Monophony is a free and open source Linux app for streaming music from YouTube. It has no ads and does not require an account.";
> +    longDescription = "Monophony allows you to stream and download music from YouTube Music without ads, as well as create and import playlists without signing in.";

```suggestion
    longDescription = "Monophony allows you to stream and download music from YouTube Music without ads, as well as create and import playlists without signing in";
```
