From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-mahjongg: 49.1.1 -> 51.0
Date: Fri, 18 Sep 2026 20:19:27 +0000
Message-ID: <564416.rc4050396534@nixpkgs.nixlore.dev>
In-Reply-To: <564416.patch.906ded2f2e8c@nixpkgs.nixlore.dev>
References: <564416@nixpkgs.nixlore.dev> <564416.patch.906ded2f2e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564416#discussion_r4050396534
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
> @@ -9,32 +9,30 @@
> [...]
> +    hash = "sha256-g4moJK97Xq6S1snGLqn94VJ/iAwQ/lEkbTi+7DG4wog=";
>    };
>  
>    nativeBuildInputs = [
>      meson
>      ninja
>      vala
> +    appstream

appstream is only for validating metadata, which is [already done upstream](https://gitlab.gnome.org/GNOME/gnome-mahjongg/-/pipelines/1112286/test_report?job_name=flatpak%40x86_64). I don't think it's worth adding this to the build closure.
