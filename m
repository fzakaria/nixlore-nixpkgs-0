From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mnemon: init at 0.2.14
Date: Sat, 15 Aug 2026 06:08:11 +0000
Message-ID: <552871.rc3788689852@nixpkgs.nixlore.dev>
In-Reply-To: <552871.patch.7b6ecb28609a@nixpkgs.nixlore.dev>
References: <552871@nixpkgs.nixlore.dev> <552871.patch.7b6ecb28609a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552871#discussion_r3788689852
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnemon/package.nix b/pkgs/by-name/mn/mnemon/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  vendorHash = "sha256-h8gGcff5mheT3kt7UFR2+yQffG52gu/zWqbREzmID/w=";
> +
> +  __structuredAttrs = true;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion

```
nit: `-s` implies `-w`
