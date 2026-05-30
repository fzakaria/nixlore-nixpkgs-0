From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biff: rename to bttf, init at 0.1.4
Date: Sat, 30 May 2026 17:16:21 +0000
Message-ID: <525261.rc3329057716@nixpkgs.nixlore.dev>
In-Reply-To: <525261.rc3323812658@nixpkgs.nixlore.dev>
References: <525261@nixpkgs.nixlore.dev> <525261.rc3323812658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525261#discussion_r3329057716
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/bttf/package.nix b/pkgs/by-name/bt/bttf/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "A command line tool for datetime arithmetic, parsing, formatting and more";
> +    homepage = "https://github.com/BurntSushi/bttf";
> +    changelog = "https://github.com/BurntSushi/bttf/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;

thx! good catch
