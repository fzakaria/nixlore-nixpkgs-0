From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotofetch: init at 0.2.22
Date: Mon, 01 Jun 2026 22:30:47 +0000
Message-ID: <526870.rc3337534710@nixpkgs.nixlore.dev>
In-Reply-To: <526870.patch.cad2211b6741@nixpkgs.nixlore.dev>
References: <526870@nixpkgs.nixlore.dev> <526870.patch.cad2211b6741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526870#discussion_r3337534710
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotofetch/package.nix b/pkgs/by-name/ko/kotofetch/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    tag = "v${version}";
> +    sha256 = "sha256-aY8HRKSHLQKjl4b7v5q3SeNMc+GJPnE2XVrEsl+nGR0=";
> +  };
> +
> +  cargoHash = "sha256-r36x/I/RaIWFEoDYXf3edpLeqGvEyozhT4EuCTSEe/k=";
> +
> +  meta = with lib; {
> +    description = "Minimalist fetch tool for Japanese quotes (written in Rust)";

```suggestion
    description = "Minimalist fetch tool for Japanese quotes";
```
awesome that it's in rust, but I don't think it's appropriate for the description
