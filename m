From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Sat, 31 Oct 2026 05:26:46 +0000
Message-ID: <578526.rc4430675275@nixpkgs.nixlore.dev>
In-Reply-To: <578526.patch.027d71b00894@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev> <578526.patch.027d71b00894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526#discussion_r4430675275
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
> @@ -115,7 +133,10 @@ rec {
>      dontWrapQtApps = true;
>  
>      makeWrapperArgs = [
> -      "--suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"
> +      "--suffix"
> +      "PATH"
> +      ":"
> +      "${lib.makeBinPath [ xdg-utils ]}"

til this is the right format for this lol
