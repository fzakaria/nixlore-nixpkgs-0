From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkslides: init at 2.0.18
Date: Tue, 16 Jun 2026 21:31:15 +0000
Message-ID: <532279.rc3424156461@nixpkgs.nixlore.dev>
In-Reply-To: <532279.patch.f3a80ee78ec6@nixpkgs.nixlore.dev>
References: <532279@nixpkgs.nixlore.dev> <532279.patch.f3a80ee78ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532279#discussion_r3424156461
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-pxCnoU03xuOZoLctSX4HbxprTGvBLCtawojnqgdVT6M=";
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/MartenBE/mkslides/commit/2ffc01714ef55c979afe2528acdcedb49e773f2f.patch?full_index=1";

This commit is not part of the upstream tree, please vendor it
- https://github.com/NixOS/nixpkgs/issues/476406
