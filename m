From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusthound-ce: init at 2.4.4
Date: Sat, 29 Nov 2025 15:37:43 +0000
Message-ID: <465538.rc2573066445@nixpkgs.nixlore.dev>
In-Reply-To: <465538.patch.dee210fef9fb@nixpkgs.nixlore.dev>
References: <465538@nixpkgs.nixlore.dev> <465538.patch.dee210fef9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465538#discussion_r2573066445
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rusthound-ce/package.nix b/pkgs/by-name/ru/rusthound-ce/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "2.4.4-unstable-2025-11-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "g0h4n";
> +    repo = "RustHound-CE";
> +    rev = "1ef03db84b09f968805fde594bf1a2e73fe95a81";
> +    hash = "sha256-wo14y0QXDZ66uOmJeuC1ifnFET96AYS1Q8U1dM8CWEM=";
> +  };

```suggestion
  src = fetchCrate {
    inherit (finalAttrs) pname version;
    hash = "sha256-WkqelaUTg6GoCoZa/DB5o40Cpfh9iAS0qrSgVwnMrHM=";
  };
```
