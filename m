From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hatsune-miku-cursors: init at 1.2.6
Date: Fri, 06 Mar 2026 02:14:24 +0000
Message-ID: <497052.rc2893423208@nixpkgs.nixlore.dev>
In-Reply-To: <497052.patch.2f27a658cc68@nixpkgs.nixlore.dev>
References: <497052@nixpkgs.nixlore.dev> <497052.patch.2f27a658cc68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497052#discussion_r2893423208
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsune-miku-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-cursors/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "hatsune-miku-cursors";
> +  version = "1.2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "supermariofps";
> +    repo = "hatsune-miku-windows-linux-cursors";
> +    rev = finalAttrs.version;

```suggestion
tag = finalAttrs.version;
```
