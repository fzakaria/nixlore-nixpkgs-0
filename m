From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Wed, 02 Sep 2026 16:12:49 +0000
Message-ID: <557438.rc3916183695@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3916183695
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      pnpm = pnpm_11;
> +      fetcherVersion = 4;
> +      hash = "sha256-eMpoFe+TfD1MVQM4JrXrfgc4MNjkeDT3GAVXJ8sbp/A=";
> +    };
> +
> +    postBuild = ''
> +      pnpm run build
> +    '';

Why not `pnpmBuildHook`?
