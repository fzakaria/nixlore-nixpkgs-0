From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flux-build: init at 3.0.10
Date: Fri, 05 Sep 2025 04:59:26 +0000
Message-ID: <440282.rc2324098886@nixpkgs.nixlore.dev>
In-Reply-To: <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
References: <440282@nixpkgs.nixlore.dev> <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440282#discussion_r2324098886
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux-build/package.nix b/pkgs/by-name/fl/flux-build/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +let
> +  version = "3.0.10";
> +  srcHash = "sha256-ToQVm69XqJgRahunUXjNnIiieqSV8TzgFdtFJktz5/g=";
> +  vendorHash = "sha256-kVi/VVVPTblDvCjvnsKxfqYELBahHmzTlW74ktdZC7k=";
> +in
> +
> +buildGoModule rec {

except version, so you need 
```suggestion
buildGoModule (finalAttrs: {
```
