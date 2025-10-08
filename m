From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: 0.1.0 -> 2025.07.14
Date: Wed, 08 Oct 2025 15:36:56 +0000
Message-ID: <442538.rc2414286375@nixpkgs.nixlore.dev>
In-Reply-To: <442538.patch.0c1e41a982b4@nixpkgs.nixlore.dev>
References: <442538@nixpkgs.nixlore.dev> <442538.patch.0c1e41a982b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442538#discussion_r2414286375
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
> @@ -8,26 +8,16 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-bYksgHTXomeEJuSk800+/PYXzMvrixSjfPnoqxStWAA=";
> -
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> -  versionCheckProgramArg = "--version";
> -  doInstallCheck = true;
> -

Has the new release version scheme broken the version check hook?
