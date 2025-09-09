From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwave: fix build, modernize
Date: Tue, 09 Sep 2025 23:51:50 +0000
Message-ID: <436509.rc2335119044@nixpkgs.nixlore.dev>
In-Reply-To: <436509.patch.75f722ce650d@nixpkgs.nixlore.dev>
References: <436509@nixpkgs.nixlore.dev> <436509.patch.75f722ce650d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436509#discussion_r2335119044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwave/package.nix b/pkgs/by-name/ai/airwave/package.nix
> @@ -18,30 +15,21 @@
> [...]
>    pname = "airwave";
>    inherit version;
>  
> -  src = airwave-src;
> +  src = fetchFromGitHub {
> +    owner = "phantom-code";
> +    repo = "airwave";
> +    rev = version;

```suggestion
    tag = version;
```
