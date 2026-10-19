From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Mon, 19 Oct 2026 22:05:41 +0000
Message-ID: <571548.rc4319352055@nixpkgs.nixlore.dev>
In-Reply-To: <571548@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4319352055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +  util-linux,
> +  webkitgtk_4_1,
> +  writeShellApplication,
> +  xar,
> +}:
> +let
> +  isLinux = stdenv.hostPlatform.isLinux;
> +  isDarwin = stdenv.hostPlatform.isDarwin;

```suggestion
  inherit (stdenv.hostPlatform) isDarwin isLinux;
```
