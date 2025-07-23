From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: fix version hash mismatch for 0.15.1
Date: Wed, 23 Jul 2025 22:15:39 +0000
Message-ID: <427849.rc2226830561@nixpkgs.nixlore.dev>
In-Reply-To: <427849.patch.f432d7fea7ec@nixpkgs.nixlore.dev>
References: <427849@nixpkgs.nixlore.dev> <427849.patch.f432d7fea7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427849#discussion_r2226830561
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
> @@ -24,8 +24,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "rakshasa";
>      repo = "rtorrent";
> -    rev = "68fdb86c723a0ae67ebaffec416af99fec41dcbc";
> -    hash = "sha256-/GWC28LsY7GcUH+SBzi01sOWVfA1lyM0r9OdUDTYbT8=";
> +    rev = "v0.15.1";

```suggestion
    rev = "v${version}";
```
