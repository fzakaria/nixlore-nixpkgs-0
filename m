From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidraninja-ghidra-scripts: add useSwift overridable boolean
Date: Tue, 23 Dec 2025 16:42:50 +0000
Message-ID: <461604.rc2643749318@nixpkgs.nixlore.dev>
In-Reply-To: <461604.rc2529924435@nixpkgs.nixlore.dev>
References: <461604@nixpkgs.nixlore.dev> <461604.rc2529924435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461604#discussion_r2643749318
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix b/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix
> @@ -5,6 +5,7 @@
>    binwalk,
>    swift,
>    yara,
> +  useSwift ? false,

This was undone. Context: https://github.com/NixOS/nixpkgs/pull/461604#pullrequestreview-3608404862 and responses.
