From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Sun, 11 Oct 2026 21:01:56 +0000
Message-ID: <564869.rc4243208070@nixpkgs.nixlore.dev>
In-Reply-To: <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev> <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4243208070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -70,6 +70,32 @@ in
> [...]
> +        systemd.services.music-assistant.environment = {
> +          MASS_APP_VAR_SPOTIFY_CLIENT_ID = "your-client-id";
> +        };
> +        ```
> +
> +        To pass multiple values at once, point Music Assistant at a JSON map of app variables
> +        with the `MASS_APP_VARS_FILE` environment variable. The upstream
> +        [app_vars.py](https://github.com/music-assistant/server/blob/5456607e50f70fe7b5d9446d6909121c8487f952/music_assistant/helpers/app_vars.py)

Can we substitute the version number here or just point to the default branch? I do not want to update that with minor updates.
