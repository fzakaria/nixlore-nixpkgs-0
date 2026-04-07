From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitex: init at 0.2.6
Date: Tue, 07 Apr 2026 01:32:59 +0000
Message-ID: <469016.rc3042445706@nixpkgs.nixlore.dev>
In-Reply-To: <469016.patch.e596fae0a6b1@nixpkgs.nixlore.dev>
References: <469016@nixpkgs.nixlore.dev> <469016.patch.e596fae0a6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469016#discussion_r3042445706
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitex/package.nix b/pkgs/by-name/mi/mitex/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-AKQrIehctDlG06R21Ia14IC7Yj2/mq/VKPOyIdDBS2g=";
> +
> +  nativeBuildInputs = [ typst ];
> +
> +  cargoBuildFlags = [
> +    "-p mitex-cli"

Looks like upstream repo is a cargo workspace.  Is it possible to use `buildAndTestSubdir` instead?
