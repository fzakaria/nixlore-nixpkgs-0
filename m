From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 15:59:42 +0000
Message-ID: <553241.rc3805778278@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805640520@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805640520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3805778278
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  pname = "superbol-studio-oss";
> +  inherit (finalAttrs.src) version;
> +
> +  vscodeExtPublisher = "OCamlPro";
> +  vscodeExtName = "SuperBOL";
> +  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
> +
> +  src = vsix;

I believe so, I was basing it on some of the other vsix from source built packages. I think there's a custom unpackPhase that specifically targets vsix, but I'll check
