From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stelliberty: init at 2.0.23
Date: Fri, 21 Aug 2026 20:59:00 +0000
Message-ID: <545174.rc3833671908@nixpkgs.nixlore.dev>
In-Reply-To: <545174.rc3833252358@nixpkgs.nixlore.dev>
References: <545174@nixpkgs.nixlore.dev> <545174.rc3833252358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545174#discussion_r3833671908
X-GitHub-Login: chillcicada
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

As far as I know, Google Sans font family is not available yet in the nixpkgs or [upstream google-fonts repo](https://github.com/google/fonts/issues/10006), even though it's already released under the OFL license. Besides, the size of google-fonts package is too big to be convenient to use as a dependency :cry:
