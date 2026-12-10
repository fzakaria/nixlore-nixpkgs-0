From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-scene-as-transition: 1.1.1 -> 1.3.1; modernise
Date: Thu, 10 Dec 2026 15:04:29 +0000
Message-ID: <591724.rc4874416271@nixpkgs.nixlore.dev>
In-Reply-To: <591724.patch.d56fe9f307bb@nixpkgs.nixlore.dev>
References: <591724@nixpkgs.nixlore.dev> <591724.patch.d56fe9f307bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591724#discussion_r4874416271
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ obs-studio ];
> +
> +  postInstall = ''
> +    rm -rf $out/obs-plugins $out/data
> +  '';

is `LINUX_PORTABLE` usable instead? (I haven't tried, just saw that in the big PR it could replace this logic)
