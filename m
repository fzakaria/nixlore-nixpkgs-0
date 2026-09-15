From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Tue, 15 Sep 2026 18:14:07 +0000
Message-ID: <544604.rc4018784906@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4018784906
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hindsight-api-slim/default.nix b/pkgs/development/python-modules/hindsight-api-slim/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/hindsight-api-slim";
> +
> +  build-system = [ hatchling ];
> +
> +  # Floors relaxed to whatever nixpkgs ships; nixpkgs is at or above every
> +  # CVE-fixing floor upstream pins (e.g. cryptography>=48.0.1 for
> +  # GHSA-537c-gmf6-5ccf). Re-evaluate on revbump.

```suggestion
```
