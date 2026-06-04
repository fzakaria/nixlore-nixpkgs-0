From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Thu, 04 Jun 2026 23:14:29 +0000
Message-ID: <523179.rc3359420734@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3359420734
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -50,13 +65,18 @@
>      .strip()
>  )
>  
> -PACKAGE_SET = "music-assistant.python.pkgs"
> +PACKAGE_SET = "music-assistant.pythonPackages"
>  PACKAGE_MAP = {
>      "git+https://github.com/MarvinSchenkel/pytube.git": "pytube",
> +    "python-mpd2": "mpd2",

https://github.com/Mic92/python-mpd2/blob/v3.1.2/pyproject.toml#L6

rename our package instead.
