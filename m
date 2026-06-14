From: "nixosclaw" <nixosclaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: 0.7.5 -> 0.8.0
Date: Sun, 14 Jun 2026 22:03:35 +0000
Message-ID: <531563.rc3410330957@nixpkgs.nixlore.dev>
In-Reply-To: <531563.rc3410220714@nixpkgs.nixlore.dev>
References: <531563@nixpkgs.nixlore.dev> <531563.rc3410220714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531563#discussion_r3410330957
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
> @@ -66,15 +68,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        ln -s ${zeroclaw-web} $out/bin/web/dist
>      '';
>  
> -  doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];

A mistake. Was supposed to be fixed on the last push.
