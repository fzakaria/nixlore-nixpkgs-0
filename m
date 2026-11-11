From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayshot: 1.6.0 -> 1.7.1-wayshot
Date: Wed, 11 Nov 2026 11:33:30 +0000
Message-ID: <586575.rc4537358086@nixpkgs.nixlore.dev>
In-Reply-To: <586575.patch.9a6a0e898c00@nixpkgs.nixlore.dev>
References: <586575@nixpkgs.nixlore.dev> <586575.patch.9a6a0e898c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586575#discussion_r4537358086
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
> @@ -24,13 +24,13 @@
> [...]
>    pname = "wayshot";
> -  version = "1.6.0";
> +  version = "1.7.1-wayshot";
>  
>    src = fetchFromGitHub {
>      owner = "waycrate";
>      repo = "wayshot";
>      rev = "v${finalAttrs.version}";

version should become `"v${finalAttrs.version}-wayshot"`
