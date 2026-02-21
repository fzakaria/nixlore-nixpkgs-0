From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctv-viewer: 0.1.9-unstable-2025-06-13 -> 0.1.9-dev
Date: Sat, 21 Feb 2026 17:58:48 +0000
Message-ID: <435266.rc2836413639@nixpkgs.nixlore.dev>
In-Reply-To: <435266.patch.e5a680a91ead@nixpkgs.nixlore.dev>
References: <435266@nixpkgs.nixlore.dev> <435266.patch.e5a680a91ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435266#discussion_r2836413639
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctv-viewer/package.nix b/pkgs/by-name/cc/cctv-viewer/package.nix
> @@ -10,14 +10,14 @@
> [...]
> -  version = "0.1.9-unstable-2025-06-13";
> +  version = "0.1.9-dev";
>  
>    src = fetchFromGitHub {
>      owner = "iEvgeny";
>      repo = "cctv-viewer";
> -    rev = "8a8fff2612ae2123b8be156c954a29706383b480";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
