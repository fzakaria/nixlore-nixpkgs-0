From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uncharles: init at 0.1.0
Date: Fri, 29 May 2026 20:41:11 +0000
Message-ID: <521315.rc3326816589@nixpkgs.nixlore.dev>
In-Reply-To: <521315.patch.a0d2b652520a@nixpkgs.nixlore.dev>
References: <521315@nixpkgs.nixlore.dev> <521315.patch.a0d2b652520a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521315#discussion_r3326816589
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uncharles/package.nix b/pkgs/by-name/un/uncharles/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "uncharles";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "leopepe";
> +    repo = "automata-atelier";
> +    rev = "uncharles-v${version}";

```suggestion
    tag = "uncharles-v${version}";
```
