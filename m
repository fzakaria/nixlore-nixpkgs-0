From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: allow easy overriding
Date: Mon, 23 Nov 2026 04:15:57 +0000
Message-ID: <543717.rc4661770383@nixpkgs.nixlore.dev>
In-Reply-To: <543717.rc3677203902@nixpkgs.nixlore.dev>
References: <543717@nixpkgs.nixlore.dev> <543717.rc3677203902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543717#discussion_r4661770383
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
> @@ -32,14 +32,13 @@
>    libsepol,
>    orc,
>    alsa-lib,
> +  withIpod ? false,

Seconded, @Uzlkav if you are still interested please do this and that will make this ready for merge.
