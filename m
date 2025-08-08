From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvs: init at 1.10.6
Date: Fri, 08 Aug 2025 20:02:42 +0000
Message-ID: <432062.rc2263893125@nixpkgs.nixlore.dev>
In-Reply-To: <432062.patch.2d8d13ae35fb@nixpkgs.nixlore.dev>
References: <432062@nixpkgs.nixlore.dev> <432062.patch.2d8d13ae35fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432062#discussion_r2263893125
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvs/package.nix b/pkgs/by-name/nv/nvs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # Completions
> +  nativeBuildInputs = [
> +    installShellFiles
> +    writableTmpDirAsHomeHook
> +  ];
> +  postInstall = ''
> +    export HOME=$TMPDIR

writableTmpDirAsHomeHook removes the need for this
```suggestion
```
