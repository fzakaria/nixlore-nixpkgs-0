From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arcan: 0.7.0.1 -> 0.7.1
Date: Sat, 03 Jan 2026 03:59:43 +0000
Message-ID: <474538.rc2658695332@nixpkgs.nixlore.dev>
In-Reply-To: <474538.patch.a8d0b9fc874a@nixpkgs.nixlore.dev>
References: <474538@nixpkgs.nixlore.dev> <474538.patch.a8d0b9fc874a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474538#discussion_r2658695332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durden/package.nix b/pkgs/by-name/du/durden/package.nix
> @@ -1,18 +1,19 @@
> [...]
> -  src = fetchFromGitHub {
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
>      owner = "letoram";
>      repo = "durden";
> -    rev = "dffb94b69355ffa9cda074c1d0a48af74b78c220";
> -    hash = "sha256-sBhlBk4vAYwedw4VerUfY80SXbVoEDid54si6qwDeXs=";
> +    tag = "0.6.3";

```suggestion
    tag = finalAttrs.version;
```
