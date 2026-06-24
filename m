From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-gamecube-loader: init at 0-unstable
Date: Wed, 24 Jun 2026 23:50:33 +0000
Message-ID: <459082.rc3470990349@nixpkgs.nixlore.dev>
In-Reply-To: <459082.patch.561613275414@nixpkgs.nixlore.dev>
References: <459082@nixpkgs.nixlore.dev> <459082.patch.561613275414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459082#discussion_r3470990349
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +buildGhidraExtension (finalAttrs: {
> +  pname = "ghidra-gamecube-loader";
> +  version = "0-unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "Cuyler36";
> +    repo = "Ghidra-GameCube-Loader";
> +    rev = "0ff5e888526cd8cbc03660445c0dcd1105c8883a";

```suggestion
    tag = finalAttrs.version;
```
