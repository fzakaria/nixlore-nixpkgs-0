From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Fri, 12 Jun 2026 12:11:14 +0000
Message-ID: <530895.rc3403229725@nixpkgs.nixlore.dev>
In-Reply-To: <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3403229725
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watt/package.nix b/pkgs/by-name/wa/watt/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "watt";
> +  version = "1.2.0";
> +  __structuredAttrs = true;
> +  src = fetchFromGitHub {
> +    owner = "notashelf";
> +    repo = "watt";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
