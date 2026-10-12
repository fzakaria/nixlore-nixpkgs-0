From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completor: init at 0.2.0
Date: Mon, 12 Oct 2026 00:18:32 +0000
Message-ID: <568244.rc4243838787@nixpkgs.nixlore.dev>
In-Reply-To: <568244.patch.52c084fbbd62@nixpkgs.nixlore.dev>
References: <568244@nixpkgs.nixlore.dev> <568244.patch.52c084fbbd62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568244#discussion_r4243838787
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-completor/package.nix b/pkgs/by-name/ba/bash-completor/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Create bash completion scripts in a declarative way";
> +    homepage = "https://github.com/adoyle-h/bash-completor";
> +    changelog = "https://github.com/adoyle-h/bash-completor/blob/v${finalAttrs.version}/CHANGELOG.md#v${finalAttrs.version}";
> +    mainProgram = "bash-completor";
> +    license = lib.licenses.asl20;

src/color.bash is embedded into the binary and is bsd3
