From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: allow easy overriding
Date: Mon, 23 Nov 2026 22:47:51 +0000
Message-ID: <543717.rc4673059319@nixpkgs.nixlore.dev>
In-Reply-To: <543717.rc3677203902@nixpkgs.nixlore.dev>
References: <543717@nixpkgs.nixlore.dev> <543717.rc3677203902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543717#discussion_r4673059319
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
> @@ -32,14 +32,13 @@
>    libsepol,
>    orc,
>    alsa-lib,
> +  withIpod ? false,

Good idea, done.
