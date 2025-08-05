From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplift: init at 2.26.0
Date: Tue, 05 Aug 2025 23:40:19 +0000
Message-ID: <431097.rc2255544433@nixpkgs.nixlore.dev>
In-Reply-To: <431097.patch.7161def4d57d@nixpkgs.nixlore.dev>
References: <431097@nixpkgs.nixlore.dev> <431097.patch.7161def4d57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431097#discussion_r2255544433
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uplift/package.nix b/pkgs/by-name/up/uplift/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Semantic versioning the easy way";
> +    longDescripton = ''

Breakdown of the CI failure:
```suggestion
    longDescription = ''
```
