From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {klayout, python3Packages.klayout, python3Packages.kfactory, python3Packages.gdsfactory}: update
Date: Sat, 28 Mar 2026 12:44:34 +0000
Message-ID: <504362.rc3004793516@nixpkgs.nixlore.dev>
In-Reply-To: <504362.patch.5bd069a82080@nixpkgs.nixlore.dev>
References: <504362@nixpkgs.nixlore.dev> <504362.patch.5bd069a82080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504362#discussion_r3004793516
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -17,13 +17,13 @@
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
If you don't mind.
