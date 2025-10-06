From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop myself
Date: Mon, 06 Oct 2025 17:59:25 +0000
Message-ID: <449200.rc2407731999@nixpkgs.nixlore.dev>
In-Reply-To: <449200.patch.26c9934eb78a@nixpkgs.nixlore.dev>
References: <449200@nixpkgs.nixlore.dev> <449200.patch.26c9934eb78a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449200#discussion_r2407731999
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alliance/package.nix b/pkgs/by-name/al/alliance/package.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation {
>      description = "(deprecated) Complete set of free CAD tools and portable libraries for VLSI design";
>      homepage = "http://coriolis.lip6.fr/";
>      license = with licenses; gpl2Plus;
> -    maintainers = with maintainers; [ l-as ];
> +    maintainers = [];

```suggestion
    maintainers = [ ];
```
same for other packages, needs the space to fix lint error. or just `nix fmt`
