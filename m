From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoptodesk: init at 1.46.90
Date: Sat, 28 Feb 2026 19:37:08 +0000
Message-ID: <495142.rc2867806750@nixpkgs.nixlore.dev>
In-Reply-To: <495142.patch.7cb4c2a2efb9@nixpkgs.nixlore.dev>
References: <495142@nixpkgs.nixlore.dev> <495142.patch.7cb4c2a2efb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142#discussion_r2867806750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoptodesk/package.nix b/pkgs/by-name/ho/hoptodesk/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    gst_all_1.gst-plugins-base
> +    gtk3
> +    libpulseaudio
> +    libva
> +    libvdpau
> +    libxcb
> +    libxfixes
> +    stdenv.cc.cc.lib

```suggestion
    (lib.getLib stdenv.cc.cc)
```
