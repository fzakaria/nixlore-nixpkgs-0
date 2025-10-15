From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fortitude: init at 0.7.5-unstable-2025-10-14
Date: Wed, 15 Oct 2025 04:25:07 +0000
Message-ID: <452024.rc2431082615@nixpkgs.nixlore.dev>
In-Reply-To: <452024.patch.8f504d1eaea9@nixpkgs.nixlore.dev>
References: <452024@nixpkgs.nixlore.dev> <452024.patch.8f504d1eaea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452024#discussion_r2431082615
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortitude/package.nix b/pkgs/by-name/fo/fortitude/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoHash = "sha256-hNAONXSy1uxm7AHvMHWNboL9NpQfvEOfTQivushp7S4=";
> +
> +  meta = {
> +    description = "Fortran linter written in Rust inspired by Ruff";
> +    license = lib.licenses.mit;
> +    mainProgram = "fortitude";
> +    maintainers = with lib.maintainers; [ loicreynier ];
> +  };

```suggestion
  meta = {
    description = "Fortran linter written in Rust inspired by Ruff";
    homepage = "https://fortitude.readthedocs.io/en/stable/";
    downloadPage = "https://github.com/PlasmaFAIR/fortitude";
    changelog = "https://github.com/PlasmaFAIR/fortitude/blob/main/CHANGELOG.md";
    license = lib.licenses.mit;
    mainProgram = "fortitude";
    maintainers = with lib.maintainers; [ loicreynier ];
    platforms = with lib.platforms; windows ++ darwin ++ linux;
  };
```
