From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Wed, 22 Oct 2025 14:13:08 +0000
Message-ID: <453928.rc2452250380@nixpkgs.nixlore.dev>
In-Reply-To: <453928.rc2451999502@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.rc2451999502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2452250380
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p nix 'python3.withPackages (pp: [ pp.requests ])'
> +#!nix-shell --pure -i python3 -p nix cacert nixfmt-rfc-style 'python3.withPackages (ps: [ ps.requests ])'

>why gplane* plugins in the dprint plugins folder haven't received updates via r-ryantm

I suspect the condition is whether Replogy has another repository, like AUR, for the plugin.

https://repology.org/projects/?search=&maintainer=&category=dprint-plugins&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=

The blue mark means nixpkgs is the only one repository.

https://github.com/user-attachments/assets/ff8c349d-97d9-4cbb-992d-46e4a0fbed7e

https://nixpkgs-update-logs.nix-community.org/

https://github.com/user-attachments/assets/85a4110c-3d92-4911-9d99-6d77903bbb80
