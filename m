From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-numismat: init at 1.10.5
Date: Thu, 16 Apr 2026 21:56:32 +0000
Message-ID: <509322.rc3096596961@nixpkgs.nixlore.dev>
In-Reply-To: <509322.patch.00169cac3417@nixpkgs.nixlore.dev>
References: <509322@nixpkgs.nixlore.dev> <509322.patch.00169cac3417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509322#discussion_r3096596961
X-GitHub-Login: SuperSandro2000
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

Should we move this to a patch to make it easier to understand what is being changed here because I have actually no clue 😅
