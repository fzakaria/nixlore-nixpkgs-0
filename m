From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.1
Date: Thu, 15 Oct 2026 02:34:35 +0000
Message-ID: <566467.rc4278430245@nixpkgs.nixlore.dev>
In-Reply-To: <566467.patch.b9ba0e1202a6@nixpkgs.nixlore.dev>
References: <566467@nixpkgs.nixlore.dev> <566467.patch.b9ba0e1202a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566467#discussion_r4278430245
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -56,6 +61,7 @@ buildDotnetModule (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        emilytrau

Can we remove @emilytrau as a maintainer? Last package bump, ~July 30th, I messaged them but never heard back. Since you want to take on maintainership too, I think two people on the package is probably enough.
