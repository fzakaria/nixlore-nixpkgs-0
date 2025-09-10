From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcx: 2025.08.17 -> 2025.09.10
Date: Wed, 10 Sep 2025 22:30:09 +0000
Message-ID: <441739.rc2338051074@nixpkgs.nixlore.dev>
In-Reply-To: <441739.patch.d002365bdacb@nixpkgs.nixlore.dev>
References: <441739@nixpkgs.nixlore.dev> <441739.patch.d002365bdacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441739#discussion_r2338051074
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
> @@ -12,16 +12,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "vrcx-team";
>      repo = "VRCX";
> -    # v2025.08.17 tag didn't bump the version
> -    rev = "fa10af8acaef6ca23866cee6fc80b1b0b0038ca5";
> -    hash = "sha256-j/NGym4tGcazDcWtiPqxHbBCbHCkkuysd+cMUPAj6Rc=";
> +    rev = "b233bbc299fca9a956db387b83d90a4dbba61175";

We should be able to use the tag here: `tag = "v2025.09.10";`
