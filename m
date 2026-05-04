From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Mon, 04 May 2026 12:59:46 +0000
Message-ID: <516412.rc3181696024@nixpkgs.nixlore.dev>
In-Reply-To: <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev> <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#discussion_r3181696024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "bahamas10";
> +    repo = "sshp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-E7nt+t1CS51YG16371LEPtQxHTJ54Ak+r0LP0erC9Mk=";
> +  };
> +
> +  preBuild = ''
> +    mkdir -p $out/man $out/bin

$out/man is wrong I think.
