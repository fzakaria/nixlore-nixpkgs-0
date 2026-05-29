From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: init at 0.2.4.8
Date: Fri, 29 May 2026 23:10:07 +0000
Message-ID: <522032.rc3327339676@nixpkgs.nixlore.dev>
In-Reply-To: <522032.rc3327142622@nixpkgs.nixlore.dev>
References: <522032@nixpkgs.nixlore.dev> <522032.rc3327142622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522032#discussion_r3327339676
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  };
> +
> +  # https://github.com/maziggy/bambuddy/blob/main/requirements.txt
> +  python = python3.withPackages (
> +    ps: with ps; [
> +      fastapi
> +      uvicorn
> +

Leftover groupings from requirements.txt fixed now thanks.
