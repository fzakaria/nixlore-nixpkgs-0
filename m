From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 13:24:08 +0000
Message-ID: <434081.rc2280429430@nixpkgs.nixlore.dev>
In-Reply-To: <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280429430
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
> +  '';
> +
> +  meta = {
> +    description = "Radicle TUI";
> +    homepage = "https://radicle.xyz";

```suggestion
    homepage = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z39mP9rQAaGmERfUMPULfPUi473tY";
    changelog = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z39mP9rQAaGmERfUMPULfPUi473tY/tree/CHANGELOG.md";
```
