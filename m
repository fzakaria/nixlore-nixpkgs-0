From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectdo: init at 1.0.0
Date: Fri, 02 Oct 2026 16:02:26 +0000
Message-ID: <444705.rc4167487806@nixpkgs.nixlore.dev>
In-Reply-To: <444705.rc4159004350@nixpkgs.nixlore.dev>
References: <444705@nixpkgs.nixlore.dev> <444705.rc4159004350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444705#discussion_r4167487806
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projectdo/package.nix b/pkgs/by-name/pr/projectdo/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dontBuild = true;
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    runHook preCheck
> +    make test
> +    runHook postCheck
> +  '';

Removed the override of `checkPhase`; `doCheck` doesn't appear to be enabled by default (nixos/rfcs#95)
