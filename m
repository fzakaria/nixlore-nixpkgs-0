From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weylus: unstable-2025-02-24 -> unstable-2025-10-08
Date: Wed, 08 Oct 2025 15:09:24 +0000
Message-ID: <449822.rc2414198557@nixpkgs.nixlore.dev>
In-Reply-To: <449822.patch.4d04fe539d72@nixpkgs.nixlore.dev>
References: <449822@nixpkgs.nixlore.dev> <449822.patch.4d04fe539d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449822#discussion_r2414198557
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
> @@ -25,13 +25,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "H-M-H";
>      repo = "weylus";
> -    rev = "5202806798ccca67c24da52ba51ee50b973b7089";
> -    sha256 = "sha256-lx1ZVp5DkQiL9/vw6PAZ34Lge+K8dfEVh6vLnCUNf7M=";
> +    rev = "56e29ecbde3a4aba994a9df047b5398feb447c1b";
> +    sha256 = "sha256-dHdgWrygSXqKf9fpYRVDj+Ql97Or/kjBfN/mECy2ipc=";

```suggestion
    hash = "sha256-dHdgWrygSXqKf9fpYRVDj+Ql97Or/kjBfN/mECy2ipc=";
```
