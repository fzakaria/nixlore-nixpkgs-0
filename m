From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Mon, 20 Apr 2026 10:21:54 +0000
Message-ID: <510123.rc3109930071@nixpkgs.nixlore.dev>
In-Reply-To: <510123.rc3107559491@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.rc3107559491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3109930071
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefab-ui/default.nix b/pkgs/development/python-modules/prefab-ui/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  pyprojectAppendix = ''
> +    [tool.hatch.build.targets.sdist.force-include]
> +    "skills" = "src/prefab_ui/_root/skills"
> +
> +    [tool.hatch.build.targets.wheel.force-include]
> +    "skills" = "src/prefab_ui/_root/skills"
> +  '';
> +

Sounds good.
