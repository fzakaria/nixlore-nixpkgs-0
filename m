From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.2.14 -> 7.2.16
Date: Thu, 20 Aug 2026 23:29:32 +0000
Message-ID: <554339.rc3826131665@nixpkgs.nixlore.dev>
In-Reply-To: <554339.patch.6e6969dc1bc0@nixpkgs.nixlore.dev>
References: <554339@nixpkgs.nixlore.dev> <554339.patch.6e6969dc1bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554339#discussion_r3826131665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -96,6 +96,14 @@ stdenv.mkDerivation {
>    ]
>    ++ kernel.moduleBuildDependencies;
>  
> +  patchPhase = ''

This must be fine in postPatch as otherwise patches breaks
