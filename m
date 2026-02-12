From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simpledbus: rename from simpleDBus, correct license
Date: Thu, 12 Feb 2026 06:25:36 +0000
Message-ID: <489658.rc2796981413@nixpkgs.nixlore.dev>
In-Reply-To: <489658.patch.44fe198287a2@nixpkgs.nixlore.dev>
References: <489658@nixpkgs.nixlore.dev> <489658.patch.44fe198287a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489658#discussion_r2796981413
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simpledbus/package.nix b/pkgs/by-name/si/simpledbus/package.nix
> @@ -40,7 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "C++ wrapper for libdbus-1";
>      homepage = "https://github.com/OpenBluetoothToolbox/SimpleBLE";
> -    license = lib.licenses.gpl3Only;
> +    # SimpleBLE (which SimpleDBus is part of) is under the Business Source License 1.1 (BUSL-1.1)
> +    # since version 0.9.0
> +    license = lib.licenses.unfree;

We have the BUSL-1.1 in our license list

```suggestion
    license = lib.licenses.bsl11;
```
