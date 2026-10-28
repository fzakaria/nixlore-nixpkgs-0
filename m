From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swytch: init at 1.6.0
Date: Wed, 28 Oct 2026 21:29:06 +0000
Message-ID: <579327.rc4406276825@nixpkgs.nixlore.dev>
In-Reply-To: <579327.patch.c30f36c0c24a@nixpkgs.nixlore.dev>
References: <579327@nixpkgs.nixlore.dev> <579327.patch.c30f36c0c24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579327#discussion_r4406276825
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swytch/package.nix b/pkgs/by-name/sw/swytch/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  vendorHash = "sha256-rjX0bB4WsFS3T6ETdCH9P08jXSVshj5dmbfmkmVM4mA=";
> +
> +  subPackages = [ "." ];
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion

```
nit: `-s` implies `-w`
