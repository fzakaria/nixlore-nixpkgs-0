From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-app: init at 1.1.11
Date: Fri, 21 Aug 2026 20:26:13 +0000
Message-ID: <554431.rc3833460625@nixpkgs.nixlore.dev>
In-Reply-To: <554431.patch.b362b947e57c@nixpkgs.nixlore.dev>
References: <554431@nixpkgs.nixlore.dev> <554431.patch.b362b947e57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554431#discussion_r3833460625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        undmg $src
> +      ''
> +    else
> +      ''
> +        dpkg-deb -x $src .
> +      '';

We could probably use unpackCmd here
