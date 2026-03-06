From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] various: take maintenance over more figsoda's Rust packages
Date: Fri, 06 Mar 2026 02:52:14 +0000
Message-ID: <496952.rc2893520393@nixpkgs.nixlore.dev>
In-Reply-To: <496952.patch.2a8be1f1a30f@nixpkgs.nixlore.dev>
References: <496952@nixpkgs.nixlore.dev> <496952.patch.2a8be1f1a30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496952#discussion_r2893520393
X-GitHub-Login: mdaniels5757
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

 versionCheckProgramArg is "--version" by default now (#463218).

```suggestion
```
