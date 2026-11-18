From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sofka: init at 0.43.0
Date: Wed, 18 Nov 2026 02:51:25 +0000
Message-ID: <588717.rc4608619199@nixpkgs.nixlore.dev>
In-Reply-To: <588717.patch.6296fa7a9638@nixpkgs.nixlore.dev>
References: <588717@nixpkgs.nixlore.dev> <588717.patch.6296fa7a9638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588717#discussion_r4608619199
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sofka/package.nix b/pkgs/by-name/so/sofka/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Kubernetes TUI, reimagined in Rust";
> +    homepage = "https://github.com/nklmilojevic/sofka";
> +    changelog = "https://github.com/nklmilojevic/sofka/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = with lib.licenses; [

```suggestion
    license = with lib.licenses; OR [
```
