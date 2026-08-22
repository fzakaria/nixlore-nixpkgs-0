From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stelliberty: init at 2.0.23
Date: Sat, 22 Aug 2026 18:57:10 +0000
Message-ID: <545174.rc3836771740@nixpkgs.nixlore.dev>
In-Reply-To: <545174.rc3833252358@nixpkgs.nixlore.dev>
References: <545174@nixpkgs.nixlore.dev> <545174.rc3833252358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545174#discussion_r3836771740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stelliberty/package.nix b/pkgs/by-name/st/stelliberty/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    hash = "sha256-l07oQCrtc5H47TUVXbEpUGl7y7460Bq/uBcYtlyxlg0=";
> +  };
> +
> +  noto-sans-sc-ttf = fetchurl {
> +    url = "https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/Variable/TTF/Subset/NotoSansSC-VF.ttf";
> +    hash = "sha256-1ouvy0iicHdJOWqhK7vYM8twQB86mmif0pAsfg0pWWQ=";
> +  };
> +in

We could always copy single files out of the package and then it is only a build time dependency but oh well. Please reconsider this when the fonts become available.
