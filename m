From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: 20250726 -> 20250729
Date: Mon, 28 Jul 2025 18:15:17 +0000
Message-ID: <429145.rc2237497993@nixpkgs.nixlore.dev>
In-Reply-To: <429145.patch.30991f3a52a0@nixpkgs.nixlore.dev>
References: <429145@nixpkgs.nixlore.dev> <429145.patch.30991f3a52a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429145#discussion_r2237497993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signalbackup-tools/package.nix b/pkgs/by-name/si/signalbackup-tools/package.nix
> @@ -13,13 +13,13 @@
> [...]
>    pname = "signalbackup-tools";
> -  version = "20250726";
> +  version = "20250727";
>  
>    src = fetchFromGitHub {
>      owner = "bepaald";
>      repo = "signalbackup-tools";
>      rev = version;

```suggestion
    tag = version;
```
