From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sat, 09 Aug 2025 16:40:01 +0000
Message-ID: <432183.rc2264849672@nixpkgs.nixlore.dev>
In-Reply-To: <432183.r3103135100@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.r3103135100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2264849672
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-epic-integration/package.nix b/pkgs/by-name/he/heroic-epic-integration/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "heroic-epic-integration";
> +  version = "0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Etaash-mathamsetty";
> +    repo = "heroic-epic-integration";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-Zn0MsaQd8Ro6eu8IQkMcLNGLVTUukwajkn8PRLfB+Yw=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-pRgs1w4bzm5Ao0zXfaNxBAR8+h7w4I+C+bm4nT7kIgU=";
```
