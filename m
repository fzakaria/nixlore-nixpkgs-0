From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 21:13:20 +0000
Message-ID: <450403.rc2417972403@nixpkgs.nixlore.dev>
In-Reply-To: <450403.patch.b1e28ccd61d8@nixpkgs.nixlore.dev>
References: <450403@nixpkgs.nixlore.dev> <450403.patch.b1e28ccd61d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450403#discussion_r2417972403
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  fetchpatch,

Not needed anymore.

```suggestion
```
