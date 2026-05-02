From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Sat, 02 May 2026 15:01:10 +0000
Message-ID: <515775.rc3176797600@nixpkgs.nixlore.dev>
In-Reply-To: <515775.rc3176722265@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev> <515775.rc3176722265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#discussion_r3176797600
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gte/package.nix b/pkgs/by-name/gt/gte/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = {
> +    description = "A collection of source code for computing in the fields of mathematics, geometry, graphics, image analysis and physics.";
> +    homepage = "https://github.com/davideberly/GeometricTools";
> +    license = lib.licenses.boost;
> +    maintainers = with lib.maintainers; [
> +      wishstudio
> +    ];
> +    platforms = lib.platforms.all;

Good point.
