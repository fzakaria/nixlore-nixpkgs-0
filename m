From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fvs2: init at 0.1.5; bottles-unwrapped: add fvs2
Date: Sun, 26 Apr 2026 20:29:17 +0000
Message-ID: <511730.rc3144113025@nixpkgs.nixlore.dev>
In-Reply-To: <511730.patch.ac41d890a9f8@nixpkgs.nixlore.dev>
References: <511730@nixpkgs.nixlore.dev> <511730.patch.ac41d890a9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511730#discussion_r3144113025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvs2/package.nix b/pkgs/by-name/fv/fvs2/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "fvs2";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "fvs-lab";
> +    repo = "fvs2";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
