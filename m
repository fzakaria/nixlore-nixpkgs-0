From: "tye-exe" <tye-exe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.1.18
Date: Mon, 29 Sep 2025 13:37:47 +0000
Message-ID: <447175.rc2388016220@nixpkgs.nixlore.dev>
In-Reply-To: <447175.rc2387956801@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev> <447175.rc2387956801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175#discussion_r2388016220
X-GitHub-Login: tye-exe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +  postPatch = ''ln -s ${./Cargo.lock} Cargo.lock'';
> +
> +  meta = {
> +    description = "Official language server for the Amber programming language";
> +    mainProgram = finalAttrs.pname;
> +    homepage = "https://github.com/amber-lang/amber-lsp";
> +    license = lib.licenses.gpl3;

Only
