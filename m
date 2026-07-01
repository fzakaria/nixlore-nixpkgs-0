From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Wed, 01 Jul 2026 16:12:25 +0000
Message-ID: <528345.rc3507465305@nixpkgs.nixlore.dev>
In-Reply-To: <528345.patch.250a5883bf28@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.patch.250a5883bf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3507465305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    wxwidgets_3_3
> +  ];
> +  buildInputs = [
> +    libepoxy
> +    portaudio
> +  ];
> +
> +  installPhase = ''

Please use makeFlags or makeBuildFlags, than also nix' core setting is respected and we could build things in parallel.
