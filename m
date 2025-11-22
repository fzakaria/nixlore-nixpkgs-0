From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sat, 22 Nov 2025 22:28:48 +0000
Message-ID: <460052.rc2553385067@nixpkgs.nixlore.dev>
In-Reply-To: <460052.rc2550648114@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev> <460052.rc2550648114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2553385067
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pymdown-extensions
> +    pyyaml
> +  ];
> +
> +  nativeCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };

Same.  I didn't know it was the default.  Does it apply to all `buildPythonApplication`?
