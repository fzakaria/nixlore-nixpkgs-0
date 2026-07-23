From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Thu, 23 Jul 2026 20:31:13 +0000
Message-ID: <539500.rc3641191029@nixpkgs.nixlore.dev>
In-Reply-To: <539500.rc3641163360@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.rc3641163360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3641191029
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linear/package.nix b/pkgs/by-name/li/linear/package.nix
> @@ -40,6 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    meta = {
>      description = "App to manage software development and track bugs";
>      homepage = "https://linear.app/";
> +    mainDarwinApp = "Linear.app";

I think it's better to be fully explicit and make it very obvious to users what we're actually setting.
