From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Thu, 05 Feb 2026 16:45:46 +0000
Message-ID: <487214.rc2770139942@nixpkgs.nixlore.dev>
In-Reply-To: <487214.patch.56569b288102@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev> <487214.patch.56569b288102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#discussion_r2770139942
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krita-plugin-gmic/package.nix b/pkgs/by-name/kr/krita-plugin-gmic/package.nix
> @@ -1,23 +1,27 @@
> [...]
> -    url = "https://files.kde.org/krita/build/dependencies/gmic-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-prbGkwFWC+LqK1WDqOwZvX5Q5LQal3dFUXzpILwF+v4=";
> +  src = fetchFromGitHub {
> +    owner = "vanyossi";
> +    repo = "gmic";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-YvTVzH5IpjMFo8WxiK0MtwRiN947cnLO/sbmOtZY404=";
>    };

@sifmelcara, about https://github.com/NixOS/nixpkgs/issues/475789#issuecomment-3703275456, did you figure out if this is the correct main repository?
