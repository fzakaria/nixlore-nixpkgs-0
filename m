From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bundle: 0.9.0 -> 0.12.0
Date: Mon, 28 Sep 2026 22:58:14 +0000
Message-ID: <567563.rc4127822540@nixpkgs.nixlore.dev>
In-Reply-To: <567563.patch.ea2e2b146a72@nixpkgs.nixlore.dev>
References: <567563@nixpkgs.nixlore.dev> <567563.patch.ea2e2b146a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567563#discussion_r4127822540
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
> @@ -53,12 +51,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    meta = {
>      description = "Wrap rust executables in OS-specific app bundles";
> -    mainProgram = "cargo-bundle";
> +    longDescription = ''
> +      cargo-bundle is a tool used to generate installers or app bundles for
> +      executables built with cargo. It can create .app and .dmg bundles for
> +      macOS, .deb packages and AppImage bundles for Linux, and .msi
> +      installers for Windows (iOS and Windows support is experimental).

I would also suggest semantic line-splitting here, e.g. (but there may be better options):


```suggestion
      cargo-bundle is a tool used to generate installers
      or app bundles for executables built with cargo.
      It can create .app and .dmg bundles for macOS, .deb packages and AppImage bundles for Linux,
      and .msi installers for Windows (iOS and Windows support is experimental).
```
