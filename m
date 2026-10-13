From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop.unwrapped: 7.2.9 -> 7.3.1
Date: Tue, 13 Oct 2026 00:40:44 +0000
Message-ID: <573040.rc4253602006@nixpkgs.nixlore.dev>
In-Reply-To: <573040.rc4253526278@nixpkgs.nixlore.dev>
References: <573040@nixpkgs.nixlore.dev> <573040.rc4253526278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573040#discussion_r4253602006
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
> @@ -109,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals (lib.elem finalAttrs.pname needsPangoTlottie) [
>      tlottie
>    ]
> +  ++ lib.optionals (lib.elem finalAttrs.pname needsWalletEngine) [

Dropped these conditionals.
