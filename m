From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-addr2line: init at 0.25.0
Date: Tue, 05 Aug 2025 17:38:38 +0000
Message-ID: <431216.rc2254947129@nixpkgs.nixlore.dev>
In-Reply-To: <431216.rc2254945168@nixpkgs.nixlore.dev>
References: <431216@nixpkgs.nixlore.dev> <431216.rc2254945168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431216#discussion_r2254947129
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-addr2line/package.nix b/pkgs/by-name/ru/rust-addr2line/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rust-addr2line";
> +  version = "0.25.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "gimli-rs";
> +    repo = "addr2line";
> +    rev = version;

Thanks!
