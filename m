From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Mon, 16 Feb 2026 20:56:21 +0000
Message-ID: <488158.rc2814016318@nixpkgs.nixlore.dev>
In-Reply-To: <488158.rc2809974133@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.rc2809974133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2814016318
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  meta = {
> +    description = "A mod manager for the game Balatro";
> +    homepage = "https://balatro-mod-manager.dasguney.com/";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ mhdask ];
> +    mainProgram = "balatro-mod-manager";

Fixed in latest commit
