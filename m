From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicpl: unstable-2024-05-14 -> 0-unstable-2025-10-24
Date: Sun, 26 Oct 2025 23:27:38 +0000
Message-ID: <453316.rc2464164344@nixpkgs.nixlore.dev>
In-Reply-To: <453316.patch.95b801922e5d@nixpkgs.nixlore.dev>
References: <453316@nixpkgs.nixlore.dev> <453316.patch.95b801922e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453316#discussion_r2464164344
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicpl/package.nix b/pkgs/by-name/bi/bicpl/package.nix
> @@ -9,14 +9,14 @@
>  
>  stdenv.mkDerivation {
>    pname = "bicpl";
> -  version = "unstable-2024-05-14";
> +  version = "unstable-2024-10-24";

```suggestion
  version = "0-unstable-2025-10-24";
```
as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
