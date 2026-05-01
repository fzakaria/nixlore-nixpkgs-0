From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Fri, 01 May 2026 08:15:37 +0000
Message-ID: <514826.rc3172573665@nixpkgs.nixlore.dev>
In-Reply-To: <514826.rc3167956856@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.rc3167956856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3172573665
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,97 +1,218 @@
> [...]
> +            };
> +
> +            environment.systemPackages = [
> +              finalAttrs.finalPackage
> +
> +              # Compile the harness test binaries (--no-run: compiled but not
> +              # executed here; the testScript below invokes them directly).
> +              (pkgs.rustPlatform.buildRustPackage {

OK
