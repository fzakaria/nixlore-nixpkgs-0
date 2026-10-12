From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aqua: init at 2.62.2
Date: Mon, 12 Oct 2026 22:26:33 +0000
Message-ID: <546548.rc4252871210@nixpkgs.nixlore.dev>
In-Reply-To: <546548.patch.f67904d072cb@nixpkgs.nixlore.dev>
References: <546548@nixpkgs.nixlore.dev> <546548.patch.f67904d072cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546548#discussion_r4252871210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    extraArgs = [ "--version-regex=^v([\\d\\.]+)$" ];
> +  };
> +
> +  meta = {
> +    inherit mainProgram;
> +    description = "Declarative CLI version manager";
> +    homepage = "https://github.com/aquaproj/aqua";
> +    changelog = "https://github.com/aquaproj/aqua/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/aquaproj/aqua/releases/tag/${finalAttrs.src.tag}";
```
