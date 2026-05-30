From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-mcp: init at 5.1.0
Date: Sat, 30 May 2026 11:21:36 +0000
Message-ID: <503500.rc3328635684@nixpkgs.nixlore.dev>
In-Reply-To: <503500.patch.46ccbef7b14a@nixpkgs.nixlore.dev>
References: <503500@nixpkgs.nixlore.dev> <503500.patch.46ccbef7b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503500#discussion_r3328635684
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "ghidra-mcp";
> +  version = "5.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bethington";
> +    repo = "ghidra-mcp";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-L1NldAplskN/3pR0juHNLBcWB39TdhvQ0U82cAL7d18=";

Hash for `v5.12.0` from `nix-prefetch-github bethington ghidra-mcp --rev v5.12.0`

```suggestion
    hash = "sha256-i/f9twCHCQLCxSW1zsQUBCdNIljRMsASODDrnkEcLoc=";
```
