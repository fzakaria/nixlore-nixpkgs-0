From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Tue, 06 Oct 2026 14:14:39 +0000
Message-ID: <570661.rc4196367018@nixpkgs.nixlore.dev>
In-Reply-To: <570661.rc4189982737@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.rc4189982737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4196367018
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh b/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
> @@ -5,17 +5,20 @@ naviPluginInstall() {
>  
>    runHook preInstall
>  
> -  mkdir -p "$out"/share

It doesn't make any difference as long as there is no whitespace.
