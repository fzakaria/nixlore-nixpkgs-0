From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: fix short-path-literals
Date: Mon, 08 Jun 2026 23:09:43 +0000
Message-ID: <522696.rc3376860819@nixpkgs.nixlore.dev>
In-Reply-To: <522696.patch.740b34f29682@nixpkgs.nixlore.dev>
References: <522696@nixpkgs.nixlore.dev> <522696.patch.740b34f29682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522696#discussion_r3376860819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -84,7 +84,7 @@ let
>    # modsrc at all.
>    withModsrc = !enableKvm;
>  
> -  virtualboxGuestAdditionsIso = callPackage guest-additions-iso/default.nix {
> +  virtualboxGuestAdditionsIso = callPackage ./guest-additions-iso/default.nix {

```suggestion
  virtualboxGuestAdditionsIso = callPackage ./guest-additions-iso {
```
