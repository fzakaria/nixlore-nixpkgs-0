From: "hchokshi" <hchokshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.trash-card: init at 2.4.7
Date: Fri, 29 May 2026 02:19:04 +0000
Message-ID: <525127.rc3321764163@nixpkgs.nixlore.dev>
In-Reply-To: <525127.rc3320178831@nixpkgs.nixlore.dev>
References: <525127@nixpkgs.nixlore.dev> <525127.rc3320178831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525127#discussion_r3321764163
X-GitHub-Login: hchokshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.entrypoint = "trashcard.js";
> +
> +  meta = {
> +    description = "TrashCard is a custom Home Assistant card that displays the your current and upcoming trash collection schedule. It uses events contained within the local calendar integration to display the information.";

Applied suggestion
