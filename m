From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu-primehack: 1.0.8 -> 1.0.9, fix darwin build
Date: Thu, 22 Oct 2026 14:11:42 +0000
Message-ID: <576892.rc4349374607@nixpkgs.nixlore.dev>
In-Reply-To: <576892.rc4347863731@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev> <576892.rc4347863731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892#discussion_r4349374607
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -52,158 +53,258 @@
> [...]
> +
> +    passthru = {
> +      tests = {
> +        version = testers.testVersion (
> +          {
> +            package = finalAttrs.finalPackage;
> +          }
> +          // variantInfo.versionTestAttrs

Alright
