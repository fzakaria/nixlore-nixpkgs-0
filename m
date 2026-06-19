From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vibe: init at 2.0.0
Date: Fri, 19 Jun 2026 04:23:26 +0000
Message-ID: <533170.rc3440228768@nixpkgs.nixlore.dev>
In-Reply-To: <533170.patch.55a722f33c57@nixpkgs.nixlore.dev>
References: <533170@nixpkgs.nixlore.dev> <533170.patch.55a722f33c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533170#discussion_r3440228768
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vibe/package.nix b/pkgs/by-name/vi/vibe/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
> +
> +  # The workspace test suite needs git, a populated worktree, and filesystem
> +  # fixtures unavailable in the Nix sandbox; tests run upstream in CI instead.
> +  doCheck = false;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

```suggestion

```
This is the default
