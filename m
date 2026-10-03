From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresqlPackages.age: update per PostgreSQL major, init for 19
Date: Sat, 03 Oct 2026 21:24:40 +0000
Message-ID: <567634.rc4174931033@nixpkgs.nixlore.dev>
In-Reply-To: <567634.rc4172880381@nixpkgs.nixlore.dev>
References: <567634@nixpkgs.nixlore.dev> <567634.rc4172880381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567634#discussion_r4174931033
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
> @@ -10,31 +10,48 @@
> [...]
> +    "16" = {
> +      version = "1.6.0-rc0";
> +      hash = "sha256-iukdi2c3CukGvjuTojybFFAZBlAw8GEfzFPr2qJuwTA=";
> +    };
> +    "15" = {
> +      version = "1.8.0-rc0";
> +      hash = "sha256-WSGsSBtGhgmmu9l30zsC4yJmuJq56AyVDeFxNqsnrvE=";
> +    };

downgraded it to 1.6.0
