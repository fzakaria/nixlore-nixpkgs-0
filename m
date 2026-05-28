From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghr-cli: init at 0.8.1
Date: Thu, 28 May 2026 16:09:25 +0000
Message-ID: <525169.rc3319140688@nixpkgs.nixlore.dev>
In-Reply-To: <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
References: <525169@nixpkgs.nixlore.dev> <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525169#discussion_r3319140688
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghr-cli/package.nix b/pkgs/by-name/gh/ghr-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoHash = "sha256-PtnQVdW9yC2309047PFt/HXV1QyqNttZ0zJ8hocLRAo=";
> +
> +  nativeCheckInputs = [
> +    git
> +  ];
> +
> +  meta = {
> +    description = "Fast terminal workspace for staying on top of GitHub.";

```suggestion
    description = "Fast terminal workspace for staying on top of GitHub";
```
