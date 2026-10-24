From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ki-ng: init at 0.0.20a; ki: switch to use maintained fork
Date: Sat, 24 Oct 2026 17:22:01 +0000
Message-ID: <575506.rc4367877211@nixpkgs.nixlore.dev>
In-Reply-To: <575506.patch.f650da7a3ff7@nixpkgs.nixlore.dev>
References: <575506@nixpkgs.nixlore.dev> <575506.patch.f650da7a3ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575506#discussion_r4367877211
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
> @@ -58,12 +64,14 @@ python3Packages.buildPythonApplication {
> [...]
> -  dontCheckRuntimeDeps = true;
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
>  
>    meta = {
>      description = "Version control for Anki collections";
>      homepage = "https://github.com/langfield/ki";

```suggestion
    homepage = "https://github.com/eljamm/ki";
```
