From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: modernize
Date: Wed, 11 Feb 2026 14:54:30 +0000
Message-ID: <489429.rc2793743551@nixpkgs.nixlore.dev>
In-Reply-To: <489429.rc2793731296@nixpkgs.nixlore.dev>
References: <489429@nixpkgs.nixlore.dev> <489429.rc2793731296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489429#discussion_r2793743551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -97,16 +98,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

That's the new standard being used everywhere I am afraid 😅
