From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidraninja-ghidra-scripts: add useSwift overridable boolean
Date: Sat, 15 Nov 2025 14:32:53 +0000
Message-ID: <461604.rc2529924435@nixpkgs.nixlore.dev>
In-Reply-To: <461604.patch.a4314b207997@nixpkgs.nixlore.dev>
References: <461604@nixpkgs.nixlore.dev> <461604.patch.a4314b207997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461604#discussion_r2529924435
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix b/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix
> @@ -5,6 +5,7 @@
>    binwalk,
>    swift,
>    yara,
> +  useSwift ? false,

I'm not sure if this should be defaulting to `false`.
