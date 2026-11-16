From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 2.8.0 -> 2.11.1
Date: Mon, 16 Nov 2026 16:28:43 +0000
Message-ID: <588972.rc4588442659@nixpkgs.nixlore.dev>
In-Reply-To: <588972.patch.48bb10223701@nixpkgs.nixlore.dev>
References: <588972@nixpkgs.nixlore.dev> <588972.patch.48bb10223701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588972#discussion_r4588442659
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
> @@ -49,6 +49,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      libportal-gtk4
>      networkmanager
>      pipewire
> +    librsvg

https://github.com/hongquan/CoBang/blob/978fa8edafe304b6a8e3894faa6834cbd78bb0ac/data/meson.build#L18

The program it contains is required at build time, so it should be in `nativeBuildInputs`.
