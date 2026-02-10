From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Tue, 10 Feb 2026 00:53:11 +0000
Message-ID: <486412.rc2785254915@nixpkgs.nixlore.dev>
In-Reply-To: <486412.patch.8d6269a73cd5@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.patch.8d6269a73cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2785254915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      icon = "SpotiFLAC";
> +      terminal = false;
> +      categories = [ "AudioVideo" ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Get Spotify tracks in true FLAC from Tidal, Qobuz & Amazon Music — no account required.";

```suggestion
    description = "Get Spotify tracks in true FLAC from Tidal, Qobuz & Amazon Music — no account required";
```
