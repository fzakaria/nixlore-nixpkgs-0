From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 15:06:41 +0000
Message-ID: <451380.rc2478479431@nixpkgs.nixlore.dev>
In-Reply-To: <451380.rc2462091051@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.rc2462091051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2478479431
X-GitHub-Login: Henry-Hiles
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

> The documentation in https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes says there should not be a trailing period, though the example in the nixpkgs manual being contradictory is bad... cc @pyrox0 for doc things

I only see `description` there, not `longDescription`, am I missing something?
