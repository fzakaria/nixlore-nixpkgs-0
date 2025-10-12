From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.prince781.vala: init at 1.1.0
Date: Sun, 12 Oct 2025 02:08:30 +0000
Message-ID: <450393.rc2423280919@nixpkgs.nixlore.dev>
In-Reply-To: <450393.patch.02946fff2c7d@nixpkgs.nixlore.dev>
References: <450393@nixpkgs.nixlore.dev> <450393.patch.02946fff2c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450393#discussion_r2423280919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix b/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    name = "vala";
> +    publisher = "prince781";
> +    version = "1.1.0";
> +    hash = "sha256-LJJDKhwzbGznyiXeB8SYir3LOM7/quYhGae1m4X/s3M=";
> +  };
> +
> +  nativeBuildInputs = [
> +    vala-language-server

In my opinion, this didn't do anything
