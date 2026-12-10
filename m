From: "Bailey-Moir" <Bailey-Moir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 21:21:48 +0000
Message-ID: <600199.rc4879412765@nixpkgs.nixlore.dev>
In-Reply-To: <600199.rc4879267572@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.rc4879267572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4879412765
X-GitHub-Login: Bailey-Moir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210212148.IOMtIk5dZ4865zL1nn5hGrmnCAe_8VxkUk52WRs3Tv0@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    description = "A flexible framework for solving PDEs with modern spectral methods";
> +    longDescription = "Dedalus is a flexible framework for solving partial differential equations using modern spectral methods. The code is open-source and developed by a team of researchers studying astrophysical, geophysical, and biological fluid dynamics.";
> +    homepage = "https://dedalus-project.github.io/";
> +    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ charps ];
> +  };
> +}

Sorry there has been a miscommunication. All the comments I resolved without comment were ones I had already fixed locally after reading through your stuff, but hadn't committed yet, as I was waiting to confirm the buildInputs thing.
