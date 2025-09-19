From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Fri, 19 Sep 2025 16:20:16 +0000
Message-ID: <444257.rc2363510716@nixpkgs.nixlore.dev>
In-Reply-To: <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2363510716
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/with-packages.nix b/pkgs/applications/science/logic/coq/with-packages.nix
> @@ -0,0 +1,70 @@
> +{
> +  lib,
> +  buildEnv,
> +  makeWrapper,

Better support on Darwin cause Darwin's shebang have some special limitations. 
```suggestion
  makeBinaryWrapper,
```
