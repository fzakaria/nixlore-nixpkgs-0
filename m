From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] various: take maintenance over more figsoda's Rust packages
Date: Fri, 06 Mar 2026 14:43:40 +0000
Message-ID: <496952.rc2896156460@nixpkgs.nixlore.dev>
In-Reply-To: <496952.rc2893520393@nixpkgs.nixlore.dev>
References: <496952@nixpkgs.nixlore.dev> <496952.rc2893520393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496952#discussion_r2896156460
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csv2svg/package.nix b/pkgs/by-name/cs/csv2svg/package.nix
> @@ -2,24 +2,33 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-RwpRxSD/oRAYD1udrHt3fy/SrrNUTVdGf+CdzQnJZ2U=";
> +  cargoHash = "sha256-f6ZMCkMVkPi4XfzRUZq7JDhCBz57K58UqY69T9mNzrU=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Good catch! Fixed it and rebased
