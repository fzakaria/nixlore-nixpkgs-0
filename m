From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stag-id3: init at 1.0
Date: Tue, 07 Oct 2025 08:47:23 +0000
Message-ID: <449102.rc2409883705@nixpkgs.nixlore.dev>
In-Reply-To: <449102.patch.a6568482d61c@nixpkgs.nixlore.dev>
References: <449102@nixpkgs.nixlore.dev> <449102.patch.a6568482d61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449102#discussion_r2409883705
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stag-id3/package.nix b/pkgs/by-name/st/stag-id3/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  ncurses,
> +  taglib,
> +  zlib,

```suggestion
  zlib,
  installShellFiles,
```
