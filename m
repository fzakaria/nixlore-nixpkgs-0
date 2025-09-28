From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.10.2 -> 3.11.0
Date: Sun, 28 Sep 2025 20:27:55 +0000
Message-ID: <446965.rc2386322163@nixpkgs.nixlore.dev>
In-Reply-To: <446965.patch.26d91b9ec05c@nixpkgs.nixlore.dev>
References: <446965@nixpkgs.nixlore.dev> <446965.patch.26d91b9ec05c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446965#discussion_r2386322163
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
> @@ -12,16 +12,16 @@
> [...]
>  buildGoModule (final: {
>    pname = "sops";
> -  version = "3.10.2";
> +  version = "3.11.0";
>  
>    src = fetchFromGitHub {
>      owner = "getsops";
>      repo = final.pname;

```suggestion
    repo = "sops";
```
