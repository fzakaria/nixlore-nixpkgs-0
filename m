From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Thu, 23 Oct 2025 11:56:07 +0000
Message-ID: <454213.rc2454875097@nixpkgs.nixlore.dev>
In-Reply-To: <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2454875097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  version = "1.1.1";
> +  pname = "bentopdf";
> +
> +  src = fetchFromGitHub {
> +    owner = "alam00000";
> +    repo = "bentopdf";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
