From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Sat, 28 Feb 2026 23:27:14 +0000
Message-ID: <492341.rc2868014423@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2856580438@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2856580438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2868014423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -191,18 +202,37 @@ python.pkgs.buildPythonApplication rec {
> [...]
>    passthru = {
>      inherit
>        python
>        pythonPath
>        providerPackages
>        providerNames
>        ;
> +    # with features described in https://github.com/music-assistant/server/blob/dev/music_assistant/providers/airplay_receiver/bin/build_binaries.sh#L50-L58

I think we can probably remove that if the airplay-receiver is enabling avahi.
