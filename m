From: "thomasjcf21" <thomasjcf21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: add support for wayland keyboard inhibit
Date: Sat, 24 Oct 2026 15:24:56 +0000
Message-ID: <577915.rc4367566679@nixpkgs.nixlore.dev>
In-Reply-To: <577915.rc4367436649@nixpkgs.nixlore.dev>
References: <577915@nixpkgs.nixlore.dev> <577915.rc4367436649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577915#discussion_r4367566679
X-GitHub-Login: thomasjcf21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -121,6 +125,8 @@ flutter329.buildFlutterApplication rec {
>      ffigen
>      yq
>      perl
> +    pkg-config
> +    wayland-scanner

You are correct, I've built and tested it locally, and confirmed without being in `nativeBuildInputs` it works as expected.
