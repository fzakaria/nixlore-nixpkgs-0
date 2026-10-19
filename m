From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add ECH options and config gen support
Date: Mon, 19 Oct 2026 17:55:05 +0000
Message-ID: <573085.rc4317052630@nixpkgs.nixlore.dev>
In-Reply-To: <573085.rc4308622264@nixpkgs.nixlore.dev>
References: <573085@nixpkgs.nixlore.dev> <573085.rc4308622264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573085#discussion_r4317052630
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1595,6 +1657,9 @@ in
>            # Logs directory and mode
>            LogsDirectory = "nginx";
>            LogsDirectoryMode = "0750";
> +          # State directory and mode
> +          StateDirectory = "nginx";
> +          StateDirectoryMode = "0750";

I feel like this is an odd default choice if there's no need for it. I'd prefer to let users do it themselves when they have a need for it.
