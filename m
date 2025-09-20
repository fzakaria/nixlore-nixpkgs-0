From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sipsimple: init at 5.3.3.2
Date: Sat, 20 Sep 2025 12:15:03 +0000
Message-ID: <428896.rc2365609906@nixpkgs.nixlore.dev>
In-Reply-To: <428896.rc2365608113@nixpkgs.nixlore.dev>
References: <428896@nixpkgs.nixlore.dev> <428896.rc2365608113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428896#discussion_r2365609906
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  pname = "python3-sipsimple";
> +  version = "5.3.3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "AGProjects";
> +    repo = "python3-sipsimple";
> +    tag = "${version}-mac";

Thanks for the report. We could also provide `--version-regex` to `nix-update-script`'s `extraArgs` in `passthru.updateScript`.
