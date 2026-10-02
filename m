From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Fri, 02 Oct 2026 10:08:33 +0000
Message-ID: <432725.rc4164777848@nixpkgs.nixlore.dev>
In-Reply-To: <432725.rc3109970190@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.rc3109970190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4164777848
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "2.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-tools";
> +    tag = "gz-tools${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-xMFJylj7OnDc7zVWiI4a/mvNpu9scz83F3bGopCt8l8=";
> +  };

done
