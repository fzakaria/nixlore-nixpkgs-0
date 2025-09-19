From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Fri, 19 Sep 2025 06:48:21 +0000
Message-ID: <441982.rc2361957179@nixpkgs.nixlore.dev>
In-Reply-To: <441982.rc2346639950@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.rc2346639950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2361957179
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    }
> +  ) sourceData;
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "orbstack";
> +  inherit version;
> +
> +  src = sources.${system} or (throw "unsupported system ${system}");

@Prince213 are you able to approve this now?
