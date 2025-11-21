From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Fri, 21 Nov 2025 19:34:28 +0000
Message-ID: <460052.rc2550770465@nixpkgs.nixlore.dev>
In-Reply-To: <460052.rc2550648114@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev> <460052.rc2550648114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2550770465
X-GitHub-Login: acid-bong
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

huh, TIL: https://github.com/NixOS/nixpkgs/blob/92080df39c31919b6ed1ac9c9c609b35e70c7ece/pkgs/development/interpreters/python/mk-python-derivation.nix#L412-L424
