From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Wed, 19 Aug 2026 13:04:34 +0000
Message-ID: <553241.rc3813197251@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805707867@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805707867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3813197251
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/autofonce/default.nix b/pkgs/development/ocaml-modules/autofonce/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "A modern runner for GNU Autoconf testsuites in m4";
> +    homepage = "https://ocamlpro.github.io/autofonce/sphinx/";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ sempiternal-aurora ];

Done for all!
