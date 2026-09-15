From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: 249 -> 262
Date: Tue, 15 Sep 2026 23:10:08 +0000
Message-ID: <559567.rc4021012253@nixpkgs.nixlore.dev>
In-Reply-To: <559567.patch.000ea66ca51c@nixpkgs.nixlore.dev>
References: <559567@nixpkgs.nixlore.dev> <559567.patch.000ea66ca51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559567#discussion_r4021012253
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
> @@ -19,20 +19,22 @@
>  let
>    canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  in
> -buildGoModule (finalAttrs: {
> +buildGo127Module (finalAttrs: {
>    pname = "llama-swap";
> -  version = "249";
> +  version = "253";

It's 255 now, see https://github.com/NixOS/nixpkgs/commit/fa99ff23d8d72a885d0a27334ad59f39240d8f24 in my fork for the hashes
