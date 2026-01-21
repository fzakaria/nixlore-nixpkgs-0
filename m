From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu-lint: init at 0.1.1
Date: Wed, 21 Jan 2026 17:24:29 +0000
Message-ID: <481302.rc2713595817@nixpkgs.nixlore.dev>
In-Reply-To: <481302.rc2713039957@nixpkgs.nixlore.dev>
References: <481302@nixpkgs.nixlore.dev> <481302.rc2713039957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481302#discussion_r2713595817
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nu-lint/package.nix b/pkgs/by-name/nu/nu-lint/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MxxKHC3B5DLvVlDLh7Pojwbjd9FUjR6SK0AE49/qhTk=";
> +  };
> +
> +  cargoHash = "sha256-OSkiB03/VL67kqh7OsekiMRoL8e0tOEGQG1CLKScE2w=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Was not aware of that practice. Good catch! I will remove it.
