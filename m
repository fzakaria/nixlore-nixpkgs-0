From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Sun, 22 Mar 2026 09:34:05 +0000
Message-ID: <502043.rc2971306665@nixpkgs.nixlore.dev>
In-Reply-To: <502043.rc2971305439@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.rc2971305439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2971306665
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwt_tool/package.nix b/pkgs/by-name/jw/jwt_tool/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A toolkit for testing, tweaking and cracking JSON Web Tokens";
> +    mainProgram = "jwt_tool";
> +    homepage = "https://github.com/ticarpi/jwt_tool";
> +    license = lib.licenses.gpl3;

`lib.licenses.gpl3` is deprecated, use `lib.licenses.gpl3Only` instead since upstream license is GPL-3.0
