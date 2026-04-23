From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix-vst: init at 0.5
Date: Thu, 23 Apr 2026 23:06:39 +0000
Message-ID: <512511.rc3134446857@nixpkgs.nixlore.dev>
In-Reply-To: <512511.patch.5d116eb686e5@nixpkgs.nixlore.dev>
References: <512511@nixpkgs.nixlore.dev> <512511.patch.5d116eb686e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512511#discussion_r3134446857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix-vst/package.nix b/pkgs/by-name/gu/guitarix-vst/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "brummer10";
> +    repo = "guitarix.vst";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
