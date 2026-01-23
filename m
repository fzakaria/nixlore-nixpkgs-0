From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: use pname and version instead of name
Date: Fri, 23 Jan 2026 08:35:26 +0000
Message-ID: <481716.rc2720211968@nixpkgs.nixlore.dev>
In-Reply-To: <481716.rc2719508341@nixpkgs.nixlore.dev>
References: <481716@nixpkgs.nixlore.dev> <481716.rc2719508341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481716#discussion_r2720211968
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -80,11 +80,12 @@
>  }:
>  
>  let
> -  drvName = "android-studio-${channel}-${version}";
> +  pname = "android-studio-${channel}";

Missed that there already was a `pname` exposed
