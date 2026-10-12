From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-numismat: init at 1.10.5
Date: Mon, 12 Oct 2026 12:21:33 +0000
Message-ID: <509322.rc4247938095@nixpkgs.nixlore.dev>
In-Reply-To: <509322.rc3096596961@nixpkgs.nixlore.dev>
References: <509322@nixpkgs.nixlore.dev> <509322.rc3096596961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509322#discussion_r4247938095
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-numismat/package.nix b/pkgs/by-name/op/open-numismat/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "open-numismat";
> +    tag = finalAttrs.version;
> +    hash = "sha256-tM0K5fDP0wbEbRF/b3uWIB4TjMoKkwDIYitWAHqqlcU=";
> +    fetchSubmodules = true;
> +  };
> +
> +  postPatch = ''
> +    sed -zi "s/'gui_scripts': \[\n\s*'open-numismat = OpenNumismat:run',\n\s*\]/'gui_scripts': []/g" setup.py

@SuperSandro2000 the upstream issue has been resolved, so I was able to remove the `postPatch`.
