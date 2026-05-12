From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crash: init at 9.0.3
Date: Tue, 12 May 2026 00:29:16 +0000
Message-ID: <507180.rc3222954411@nixpkgs.nixlore.dev>
In-Reply-To: <507180.patch.9150f31b10a0@nixpkgs.nixlore.dev>
References: <507180@nixpkgs.nixlore.dev> <507180.patch.9150f31b10a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507180#discussion_r3222954411
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash/package.nix b/pkgs/by-name/cr/crash/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  '';
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    bison
> +    texinfo
> +  ];

```suggestion
    installShellFiles
  ];
```
