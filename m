From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kratix: init at 0.7.0
Date: Sat, 16 Aug 2025 23:29:03 +0000
Message-ID: <434305.rc2280644224@nixpkgs.nixlore.dev>
In-Reply-To: <434305.patch.b8bf7f13ee5b@nixpkgs.nixlore.dev>
References: <434305@nixpkgs.nixlore.dev> <434305.patch.b8bf7f13ee5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434305#discussion_r2280644224
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kratix/package.nix b/pkgs/by-name/kr/kratix/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  subPackages = [ "cmd/kratix" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/kratix";
> +  versionCheckProgramArg = "--version";

```suggestion
```

I'm pretty sure this is the default.
