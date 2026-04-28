From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: Fix dead changelog urls
Date: Tue, 28 Apr 2026 20:07:57 +0000
Message-ID: <514344.rc3156872100@nixpkgs.nixlore.dev>
In-Reply-To: <514344.patch.58ae593979e2@nixpkgs.nixlore.dev>
References: <514344@nixpkgs.nixlore.dev> <514344.patch.58ae593979e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514344#discussion_r3156872100
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-info/package.nix b/pkgs/by-name/ca/cargo-info/package.nix
> @@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Cargo subcommand to show crates info from crates.io";
>      mainProgram = "cargo-info";
>      homepage = "https://gitlab.com/imp/cargo-info";
> -    changelog = "https://gitlab.com/imp/cargo-info/-/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    changelog = "https://gitlab.com/imp/cargo-info/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";

No entry for `0.7.7` in the changelog, is upstream aware of this?
