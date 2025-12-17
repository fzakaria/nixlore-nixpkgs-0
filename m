From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: 0.3.5 -> 0.3.6
Date: Wed, 17 Dec 2025 09:29:48 +0000
Message-ID: <471579.rc2626270617@nixpkgs.nixlore.dev>
In-Reply-To: <471579.patch.279c4ce68a6e@nixpkgs.nixlore.dev>
References: <471579@nixpkgs.nixlore.dev> <471579.patch.279c4ce68a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471579#discussion_r2626270617
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
> @@ -16,16 +16,16 @@
>  
>  rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage {
```
CI complains because of the unused `rec`. It might be better to remove it and add it in the future back (or use an alternative with #315337 in mind).
