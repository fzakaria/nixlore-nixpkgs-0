From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Fri, 24 Apr 2026 12:39:29 +0000
Message-ID: <511524.rc3137726277@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3137726277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/proofwidgets/default.nix b/pkgs/development/lean-modules/proofwidgets/default.nix
> @@ -8,12 +9,12 @@
> [...]
> -  version = "0.0.95";
> +  version = "0.0.95+lean-v4.29.1";
>    src = fetchFromGitHub {
>      owner = "leanprover-community";
>      repo = "ProofWidgets4";
> -    tag = "v${version}";
> -    hash = "sha256-LETljr+QEU6CxprR3pB4hUzhgCD8PrIuiPOgTIdhHVM=";
> +    tag = "v0.0.95+lean-v4.29.1";

```suggestion
    tag = "v${version}";
```
