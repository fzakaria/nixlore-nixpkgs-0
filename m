From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 147.0.3912.98 -> 148.0.3967.54
Date: Tue, 19 May 2026 15:03:31 +0000
Message-ID: <519533.rc3267346331@nixpkgs.nixlore.dev>
In-Reply-To: <519533.patch.45ae0cc8b220@nixpkgs.nixlore.dev>
References: <519533@nixpkgs.nixlore.dev> <519533.patch.45ae0cc8b220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519533#discussion_r3267346331
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -170,11 +170,10 @@ let
>  in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "microsoft-edge";
> -  version = "146.0.3856.84";
> +  version = "148.0.3967.54";
>  
>    src = fetchurl {
> -    url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";

Is this correct?
