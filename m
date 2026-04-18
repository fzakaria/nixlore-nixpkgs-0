From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radioboat: 0.3.0 -> 0.6.0
Date: Sat, 18 Apr 2026 11:28:00 +0000
Message-ID: <511128.rc3105068324@nixpkgs.nixlore.dev>
In-Reply-To: <511128.patch.487431d6b075@nixpkgs.nixlore.dev>
References: <511128@nixpkgs.nixlore.dev> <511128.patch.487431d6b075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511128#discussion_r3105068324
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radioboat/package.nix b/pkgs/by-name/ra/radioboat/package.nix
> @@ -46,20 +52,15 @@ buildGoModule (finalAttrs: {
>        --zsh <($out/bin/radioboat completion zsh)
>    '';
> 
> -  passthru = {

Why remove the update script?
