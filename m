From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colloid-cursors: init at 2025-07-19
Date: Sat, 07 Mar 2026 06:30:05 +0000
Message-ID: <487168.rc2899111504@nixpkgs.nixlore.dev>
In-Reply-To: <487168.patch.819c818085af@nixpkgs.nixlore.dev>
References: <487168@nixpkgs.nixlore.dev> <487168.patch.819c818085af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487168#discussion_r2899111504
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colloid-cursors/package.nix b/pkgs/by-name/co/colloid-cursors/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "colloid-cursors";
> +  version = "2025-07-19";
> +
> +  src = fetchFromGitHub {
> +    owner = "vinceliuice";
> +    repo = "Colloid-icon-theme";
> +    tag = "2025-07-19";

```suggestion
    tag = finalAttrs.version;
```
