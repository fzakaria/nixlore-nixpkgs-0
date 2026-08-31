From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Mon, 31 Aug 2026 16:01:56 +0000
Message-ID: <548899.rc3896164973@nixpkgs.nixlore.dev>
In-Reply-To: <548899.rc3877342637@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.rc3877342637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3896164973
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisbloom/package.nix b/pkgs/by-name/re/redisbloom/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=${redis.version}" ];
> +  };
> +
> +  meta = {
> +    description = "Probabilistic Datatypes Module for Redis";
> +    license = lib.licenses.agpl3Only;
> +    platforms = [

I mean to use lib.platforms.linux instead the list of strings
