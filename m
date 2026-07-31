From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-monitor: enable GPU monitoring
Date: Fri, 31 Jul 2026 23:18:15 +0000
Message-ID: <547684.rc3693888241@nixpkgs.nixlore.dev>
In-Reply-To: <547684.rc3693689250@nixpkgs.nixlore.dev>
References: <547684@nixpkgs.nixlore.dev> <547684.rc3693689250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547684#discussion_r3693888241
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-monitor/package.nix b/pkgs/by-name/co/cosmic-monitor/package.nix
> @@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      just
>      libcosmicAppHook
>      rustPlatform.bindgenHook
> +    autoAddDriverRunpath # for GPU monitoring

Does `cudaSupport` change anything else about the derivation besides the hook? If not, might as well keep as is
