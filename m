From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Plex kodi addon
Date: Sun, 24 Aug 2025 21:53:40 +0000
Message-ID: <435793.rc2296819680@nixpkgs.nixlore.dev>
In-Reply-To: <435793.patch.ba0d0d88ce18@nixpkgs.nixlore.dev>
References: <435793@nixpkgs.nixlore.dev> <435793.patch.ba0d0d88ce18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435793#discussion_r2296819680
X-GitHub-Login: aanderse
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

```suggestion
  passthru = {
    pythonPath = "lib";
```

i kinda expected to see a `pythonPath` definition here... you're saying this plugin worked completely fine without the above?
