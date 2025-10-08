From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: 0.1.0 -> 2025.07.14
Date: Wed, 08 Oct 2025 15:53:34 +0000
Message-ID: <442538.rc2414335683@nixpkgs.nixlore.dev>
In-Reply-To: <442538.rc2414286375@nixpkgs.nixlore.dev>
References: <442538@nixpkgs.nixlore.dev> <442538.rc2414286375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442538#discussion_r2414335683
X-GitHub-Login: mahyarmirrashed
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

Good question! No, it has not: https://github.com/JFryy/systemd-lsp/blob/main/src/main.rs#L407-L410
