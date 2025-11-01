From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Sat, 01 Nov 2025 07:53:01 +0000
Message-ID: <455551.rc2483185652@nixpkgs.nixlore.dev>
In-Reply-To: <455551.rc2482750814@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.rc2482750814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2483185652
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +  enableStb ? true,
> +  enablePng ? true,
> +  enableOpenexr ? true,
> +  enableFfmpeg ? true,
> +  enableUsd ? false,
> +  # enableBmd ? false, # Blackmagic Design
> +  # enableQt6 ? false,
> +  # enableQt5 ? false,

- Blackmagic Design is proprietary software and is not packaged in nixpkgs.
- I’m not familiar with the Qt ecosystem in nixpkgs, especially when it comes to a GTK application.

Also, these features are all optional and disabled by default in the upstream. So I commented them out here and am waiting for others who might need these features.
