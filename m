From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Sun, 19 Apr 2026 21:48:06 +0000
Message-ID: <510123.rc3107559491@nixpkgs.nixlore.dev>
In-Reply-To: <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3107559491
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

Shouldn't this be upstreamed? If so, would you mind opening a PR?
