From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rns-page-node: init at 1.1.0
Date: Tue, 05 Aug 2025 16:59:41 +0000
Message-ID: <430984.rc2254864440@nixpkgs.nixlore.dev>
In-Reply-To: <430984.rc2254337900@nixpkgs.nixlore.dev>
References: <430984@nixpkgs.nixlore.dev> <430984.rc2254337900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430984#discussion_r2254864440
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rns-page-node/package.nix b/pkgs/by-name/rn/rns-page-node/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/Sudo-Ivan/rns-page-node";
> +    changelog = "https://github.com/Sudo-Ivan/rns-page-node/releases/tag/${src.tag}";
> +    description = "Program to serve pages and files over the Reticulum network";
> +    mainProgram = "rns-page-node";
> +    license = lib.licenses.gpl3;

fixed
