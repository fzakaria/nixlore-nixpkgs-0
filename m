From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmnet-helper: init at v0.12.0
Date: Thu, 07 May 2026 00:30:44 +0000
Message-ID: <495633.rc3198297755@nixpkgs.nixlore.dev>
In-Reply-To: <495633.patch.9357a16da496@nixpkgs.nixlore.dev>
References: <495633@nixpkgs.nixlore.dev> <495633.patch.9357a16da496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495633#discussion_r3198297755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmnet-helper/package.nix b/pkgs/by-name/vm/vmnet-helper/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vmnet-helper";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nirs";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "vmnet-helper";
```
thats an anti pattern
