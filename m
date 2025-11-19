From: "pengwius" <pengwius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Wed, 19 Nov 2025 13:19:46 +0000
Message-ID: <459764.rc2541986136@nixpkgs.nixlore.dev>
In-Reply-To: <459764.rc2539734005@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev> <459764.rc2539734005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#discussion_r2541986136
X-GitHub-Login: pengwius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-delete-all-messages/package.nix b/pkgs/by-name/te/telegram-delete-all-messages/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Delete your Telegram messages in supergroups";
> +    homepage = "https://github.com/pengwius/telegram-delete-all-messages";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ pengwius ];

Done!
