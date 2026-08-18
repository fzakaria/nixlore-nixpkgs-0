From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 15:53:32 +0000
Message-ID: <553241.rc3805726933@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.88de0c3bf459@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.88de0c3bf459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3805726933
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/goblint-cil/default.nix b/pkgs/development/ocaml-modules/goblint-cil/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "goblint";
> +    repo = "cil";
> +    tag = finalAttrs.version;
> +    hash = "sha256-nfu8LqTNyx/pkTlAHSay8q3KSYQ+asNAnnZjPUhkNwg=";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs bin

Isn't there a hook for that?
