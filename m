From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: 1.0-34-g93b2db9 -> 2.0
Date: Sat, 10 Jan 2026 10:25:58 +0000
Message-ID: <478673.rc2678532205@nixpkgs.nixlore.dev>
In-Reply-To: <478673.patch.78eb85149587@nixpkgs.nixlore.dev>
References: <478673@nixpkgs.nixlore.dev> <478673.patch.78eb85149587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478673#discussion_r2678532205
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linenoise/package.nix b/pkgs/by-name/li/linenoise/package.nix
> @@ -8,13 +8,13 @@
>  
>  stdenv.mkDerivation {

You could introduce `finalAttrs` and then use it to deduplicate version in `src` 
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
