From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lis: init at 2.1.10
Date: Mon, 29 Sep 2025 21:00:54 +0000
Message-ID: <447222.rc2389264455@nixpkgs.nixlore.dev>
In-Reply-To: <447222.patch.80ed44292147@nixpkgs.nixlore.dev>
References: <447222@nixpkgs.nixlore.dev> <447222.patch.80ed44292147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447222#discussion_r2389264455
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "anishida";
> +    repo = "lis";
> +    rev = "19359dce3fedda2ced2f22db3188761d449781c4";
> +    hash = "sha256-IVlxA2/Bko1s0TJTDrM7uuVa3bzvP5VTuywaqwWcG7Y=";
> +  };
> +

```suggestion

  enableParallelBuilding = true;

```
