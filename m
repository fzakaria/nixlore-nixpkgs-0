From: "BlueDrink9" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Plex kodi addon
Date: Sun, 24 Aug 2025 22:07:54 +0000
Message-ID: <435793.rc2296828867@nixpkgs.nixlore.dev>
In-Reply-To: <435793.rc2296819680@nixpkgs.nixlore.dev>
References: <435793@nixpkgs.nixlore.dev> <435793.rc2296819680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435793#discussion_r2296828867
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/plex-for-kodi/default.nix b/pkgs/applications/video/kodi/addons/plex-for-kodi/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    six
> +    requests
> +    kodi-six
> +  ];
> +
> +  passthru = {

yeah, completely fine. What does that normally do?
