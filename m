From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Fri, 25 Sep 2026 17:14:06 +0000
Message-ID: <554009.rc4106898070@nixpkgs.nixlore.dev>
In-Reply-To: <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r4106898070
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,57 @@
> [...]
> +      enable = lib.mkEnableOption "VideoLAN's VLC media player";
> +      package = lib.mkPackageOption pkgs "vlc" { };
> +
> +      chromecast.openFirewall = lib.mkEnableOption "" // {
> +        description = ''
> +          Open the default port (8010) in the firewall for Chromecast to work.
> +
> +          Make sure to use the {package}`vlc` package with

```suggestion
          Make sure to use the `vlc` package with
```

`{package}` doesn't exist, hence the CI failure
