From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: 8.4.0 -> 9.0.0
Date: Tue, 20 Oct 2026 21:38:14 +0000
Message-ID: <576426.rc4330610628@nixpkgs.nixlore.dev>
In-Reply-To: <576426.patch.18089db89b90@nixpkgs.nixlore.dev>
References: <576426@nixpkgs.nixlore.dev> <576426.patch.18089db89b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576426#discussion_r4330610628
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
> @@ -11,15 +12,22 @@
> [...]
>      owner = "stephenberry";
>      repo = "glaze";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-AFq2ctnmFyvkepGSuzYUEqyXhSnykhkkBPao+xVQVL4=";
> +    hash = "sha256-dzvKhaSfaDuJ+yHep+OgC6kTRMW59kOtSDw2KD1drVI=";
>    };
>  
> +  patches = [

```suggestion
  # Rename minify/prettify emit lambda to avoid Qt macro (fixes vicinae until a newer release drops)
  patches = [
```
