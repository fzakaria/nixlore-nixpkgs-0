From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-features-manager: 0.11.0 -> 0.12.0
Date: Wed, 12 Aug 2026 21:46:44 +0000
Message-ID: <545586.rc3770576984@nixpkgs.nixlore.dev>
In-Reply-To: <545586.patch.3e8c407bf3e0@nixpkgs.nixlore.dev>
References: <545586@nixpkgs.nixlore.dev> <545586.patch.3e8c407bf3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545586#discussion_r3770576984
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-features-manager/package.nix b/pkgs/by-name/ca/cargo-features-manager/package.nix
> @@ -1,25 +1,24 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "ToBinio";
> -    repo = "cargo-features-manager";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-ay6nhRmGRBURisfr7qnnWCKn8JCnFh9x0TJ7vK2p4PU=";
> +  src = fetchgit {
> +    url = "https://tangled.org/tobinio.dev/cargo-features-manager";

```suggestion
    url = "https://tangled.org/did:plc:ecwggpjedavt2waazmc4nuft";
```
