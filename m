From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml2nix: init at 0.3.0
Date: Fri, 29 Aug 2025 09:44:58 +0000
Message-ID: <438167.rc2309708630@nixpkgs.nixlore.dev>
In-Reply-To: <438167.patch.3beea729d634@nixpkgs.nixlore.dev>
References: <438167@nixpkgs.nixlore.dev> <438167.patch.3beea729d634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438167#discussion_r2309708630
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml2nix/package.nix b/pkgs/by-name/ya/yaml2nix/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = {
> +    description = "Command line tool to convert YAML into a Nix expression";
> +    homepage = "https://github.com/euank/yaml2nix";
> +    changelog = "https://github.com/euank/yaml2nix/releases/tag/${finalAttrs.src.tag}";
> +    maintainers = with lib.maintainers; [
> +      gepbird
> +    ];
> +    license = lib.licenses.gpl3;

gpl3 (the Nix variable) is deprecated, use gpl3Only or gpl3Plus
