From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Tue, 12 May 2026 13:40:15 +0000
Message-ID: <514876.rc3226844538@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.a513b83ffc07@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.a513b83ffc07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3226844538
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memtailor/package.nix b/pkgs/by-name/me/memtailor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "memtailor";
> +  version = "1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Macaulay2";
> +    repo = "memtailor";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
