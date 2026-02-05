From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Thu, 05 Feb 2026 23:28:24 +0000
Message-ID: <487214.rc2771580774@nixpkgs.nixlore.dev>
In-Reply-To: <487214.rc2770139942@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev> <487214.rc2770139942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#discussion_r2771580774
X-GitHub-Login: sifmelcara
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

Previously they were fetching the source from a random `files.kde.org` URL, they changed that so now it should be clear
