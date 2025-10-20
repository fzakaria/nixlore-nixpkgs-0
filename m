From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDict.uz_UZ: init at 0.1.0
Date: Mon, 20 Oct 2025 12:21:18 +0000
Message-ID: <446038.rc2444854329@nixpkgs.nixlore.dev>
In-Reply-To: <446038.patch.a0c6dcede70b@nixpkgs.nixlore.dev>
References: <446038@nixpkgs.nixlore.dev> <446038.patch.a0c6dcede70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446038#discussion_r2444854329
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
> @@ -821,6 +821,33 @@ rec {
> [...]
> +  uz-uz = mkDict rec {
> +    pname = "hunspell-dict-uz-uz";
> +    version = "0.1.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "uzbek-net";
> +      repo = "uz-hunspell";
> +      rev = version;

```suggestion
      tag = version;
```
Nit
