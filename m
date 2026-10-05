From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Mon, 05 Oct 2026 23:37:58 +0000
Message-ID: <570661.rc4189982737@nixpkgs.nixlore.dev>
In-Reply-To: <570661.patch.efcf3c9c25be@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.patch.efcf3c9c25be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4189982737
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh b/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
> @@ -5,17 +5,20 @@ naviPluginInstall() {
>  
>    runHook preInstall
>  
> -  mkdir -p "$out"/share

I typically quote as little as possible, probably a stylistic diff, is there a good reason to quote the entire string vs just the variable?
