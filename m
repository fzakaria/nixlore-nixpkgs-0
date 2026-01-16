From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lazymake: init at 0.2.0
Date: Fri, 16 Jan 2026 04:56:58 +0000
Message-ID: <479887.rc2696910771@nixpkgs.nixlore.dev>
In-Reply-To: <479887.patch.ca7c6429889a@nixpkgs.nixlore.dev>
References: <479887@nixpkgs.nixlore.dev> <479887.patch.ca7c6429889a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479887#discussion_r2696910771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazymake/package.nix b/pkgs/by-name/la/lazymake/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildGoModule rec {
> +  pname = "lazymake";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rshelekhov";
> +    repo = "lazymake";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
