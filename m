From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.gruvbox: unstable-2022-04-19 -> 2.0.1
Date: Wed, 10 Sep 2025 16:34:22 +0000
Message-ID: <441723.rc2337300616@nixpkgs.nixlore.dev>
In-Reply-To: <441723.patch.50ba678725f9@nixpkgs.nixlore.dev>
References: <441723@nixpkgs.nixlore.dev> <441723.patch.50ba678725f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441723#discussion_r2337300616
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -370,12 +370,12 @@ in
>    gruvbox = mkTmuxPlugin {
>      pluginName = "gruvbox";
>      rtpFilePath = "gruvbox-tpm.tmux";
> -    version = "unstable-2022-04-19";
> +    version = "unstable-2025-09-10";

another thing: long since this plugin was introduced, versioning standards changed a bit. now you have to prepend a numeric version to `-unstable-DATE`:
- either the latest tag, if any
- or 0, if no versioning or it's not good (not alphabetic)
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

given the release tags (https://github.com/egel/tmux-gruvbox/releases), it should be 2.0.1 currently. even just 2.0.1, as the commit is exactly on the tag
```suggestion
    version = "2.0.1";
```
