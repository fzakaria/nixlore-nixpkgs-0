From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Fri, 03 Oct 2025 14:07:06 +0000
Message-ID: <431371.rc2402069156@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2402069156
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/linux.nix b/pkgs/by-name/di/dingtalk/linux.nix
> @@ -0,0 +1,168 @@
> [...]
> +    libappindicator-gtk3
> +    libdbusmenu-gtk3
> +    libXt
> +    libXmu
> +    pango
> +  ];
> +in
> +stdenv.mkDerivation {

Do we need a compiler?
