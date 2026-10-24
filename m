From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: add support for wayland keyboard inhibit
Date: Sat, 24 Oct 2026 14:36:38 +0000
Message-ID: <577915.rc4367436649@nixpkgs.nixlore.dev>
In-Reply-To: <577915.patch.b34e4416acfa@nixpkgs.nixlore.dev>
References: <577915@nixpkgs.nixlore.dev> <577915.patch.b34e4416acfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577915#discussion_r4367436649
X-GitHub-Login: JohnRTitor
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

IIRC, being in buildInputs also makes it available at build time.
