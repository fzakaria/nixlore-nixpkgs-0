From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0.0.1-unstable-2025-10-29 -> 0.0.1
Date: Fri, 31 Oct 2025 15:19:21 +0000
Message-ID: <457254.rc2481780498@nixpkgs.nixlore.dev>
In-Reply-To: <457254.patch.bd3db0a480e2@nixpkgs.nixlore.dev>
References: <457254@nixpkgs.nixlore.dev> <457254.patch.bd3db0a480e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457254#discussion_r2481780498
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -64,15 +64,15 @@ let
> [...]
> +  version = "0.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "servo";
>      repo = "servo";
> -    rev = "32c0c41d118e55fda1ab9aa778c2a59fa27710e9";
> -    hash = "sha256-kQbwqKTsW5gkEeHE7Yp/fbGObjUJnvOG/0U6RSZc7oU=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
