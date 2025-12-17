From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Wed, 17 Dec 2025 15:03:07 +0000
Message-ID: <465521.rc2627422471@nixpkgs.nixlore.dev>
In-Reply-To: <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev> <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#discussion_r2627422471
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  vendorHash = "sha256-jP4arRoTDcjRXZvLx7R/1pp5gRMpfZa7AAJDV+WLGhY=";
> +
> +  subPackages = [ "cmd/gwq" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/d-kuro/gwq/internal/cmd.version=v${version}"

```suggestion
    "-X github.com/d-kuro/gwq/internal/cmd.version=v${finalAttrs.version}"
```
