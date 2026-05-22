From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Fri, 22 May 2026 23:39:47 +0000
Message-ID: <516412.rc3291635848@nixpkgs.nixlore.dev>
In-Reply-To: <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev> <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#discussion_r3291635848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-E7nt+t1CS51YG16371LEPtQxHTJ54Ak+r0LP0erC9Mk=";
> +  };
> +
> +  outputs = [
> +    "out"
> +    "man"
> +  ];

```suggestion
  ];

  nativeBuildInputs = [
    installShellFiles
  ];
```
