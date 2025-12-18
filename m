From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: rename to jellyfin-desktop
Date: Thu, 18 Dec 2025 12:00:38 +0000
Message-ID: <470833.rc2630776269@nixpkgs.nixlore.dev>
In-Reply-To: <470833.rc2630593570@nixpkgs.nixlore.dev>
References: <470833@nixpkgs.nixlore.dev> <470833.rc2630593570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470833#discussion_r2630776269
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-desktop/default.nix b/pkgs/applications/video/jellyfin-desktop/default.nix
> @@ -4,30 +4,38 @@
> [...]
> +  patches = [
> +    ./non-fatal-unique-app.patch
> +  ];
>  
>    nativeBuildInputs = [
>      cmake
>      ninja
> +    python3

Alright.

nitpick (feel free to ignore): we could potentially guard that behind a isdarwin condition.
