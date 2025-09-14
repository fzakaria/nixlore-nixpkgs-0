From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sbom: init at 0.10.0
Date: Sun, 14 Sep 2025 16:02:49 +0000
Message-ID: <431441.rc2347411613@nixpkgs.nixlore.dev>
In-Reply-To: <431441.patch.b5c03f5e5906@nixpkgs.nixlore.dev>
References: <431441@nixpkgs.nixlore.dev> <431441.patch.b5c03f5e5906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431441#discussion_r2347411613
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-sbom/package.nix b/pkgs/by-name/ca/cargo-sbom/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = {
> +    description = "Create software bill of materials (SBOM) for Rust";
> +    homepage = "https://github.com/psastras/sbom-rs";
> +    license = [ lib.licenses.mit ];
> +    maintainers = with lib.maintainers; [
> +      matthiasbeyer
> +    ];
> +    mainProgram = "cargo-sbom";

needs `meta.platforms`, most probably `lib.platforms.all`, since the project's Readme lists no OS/arch restrictions
