From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 07:41:06 +0000
Message-ID: <500215.rc2938656887@nixpkgs.nixlore.dev>
In-Reply-To: <500215.rc2938119873@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.rc2938119873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938656887
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-data/package.nix b/pkgs/by-name/de/depthai-data/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    homepage = "https://github.com/Amronos/depthai-data";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +      amronos
> +    ];
> +  };
> +})

We could also do it like this, but I feel that would end up being more work. Phodina has made a neat script in [depthai-data](https://github.com/Amronos/depthai-data) that just scans the cmake for the artifacts and adds them to the repo.
