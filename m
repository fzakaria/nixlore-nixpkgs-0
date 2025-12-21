From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidraninja-ghidra-scripts: add useSwift overridable boolean
Date: Sun, 21 Dec 2025 22:25:27 +0000
Message-ID: <461604.rc2638156187@nixpkgs.nixlore.dev>
In-Reply-To: <461604.rc2529924435@nixpkgs.nixlore.dev>
References: <461604@nixpkgs.nixlore.dev> <461604.rc2529924435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461604#discussion_r2638156187
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix b/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix
> @@ -5,6 +5,7 @@
>    binwalk,
>    swift,
>    yara,
> +  useSwift ? false,

done
