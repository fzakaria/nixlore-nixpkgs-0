From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grayjay: unvendor CEF and fix aarch64-linux
Date: Thu, 24 Sep 2026 18:57:32 +0000
Message-ID: <566601.rc4097321679@nixpkgs.nixlore.dev>
In-Reply-To: <566601.patch.9806a66c3bbf@nixpkgs.nixlore.dev>
References: <566601@nixpkgs.nixlore.dev> <566601.patch.9806a66c3bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566601#discussion_r4097321679
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cef-binary_141_0_10/package.nix b/pkgs/by-name/ce/cef-binary_141_0_10/package.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +cef-binary.override {
> +  version = "141.0.10";
> +  gitRevision = "1d65b0d";
> +  chromiumVersion = "141.0.7390.123";
> +  srcHashes = {
> +    aarch64-linux = "sha256-CJGCJRIMV8UBummf6uHe8NV0Y+HWRZTKZuNB08xD30Y=";
> +    x86_64-linux = lib.fakeHash;

If someone has an x86_64 machine they can use to give me the hash that'd be appreciated
