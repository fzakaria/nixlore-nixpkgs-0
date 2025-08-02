From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:46:40 +0000
Message-ID: <430180.rc2249270144@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249270144
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
> @@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://clusterlabs.org/pacemaker/";
> -    description = "Pacemaker is an open source, high availability resource manager suitable for both small and large clusters";
> +    description = "An open source, high availability resource manager suitable for both small and large clusters";

```suggestion
    description = "Open source, high availability resource manager suitable for both small and large clusters";
```
