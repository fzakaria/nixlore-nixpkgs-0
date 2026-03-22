From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.podcats: fix build failure; adopt
Date: Sun, 22 Mar 2026 13:18:31 +0000
Message-ID: <501694.rc2971516659@nixpkgs.nixlore.dev>
In-Reply-To: <501694.patch.509366436f9d@nixpkgs.nixlore.dev>
References: <501694@nixpkgs.nixlore.dev> <501694.patch.509366436f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501694#discussion_r2971516659
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
> @@ -1,40 +1,38 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "jakubroztocil";
> +    owner = "jkbrzt";
>      repo = "podcats";
> -    tag = version;
> +    tag = finalAttrs.version;
>      sha256 = "sha256-1Jg9bR/3qMim3q5qVwUVbxeLNaXaCU6SplBUaRXeLpo=";

```suggestion
    hash = "sha256-1Jg9bR/3qMim3q5qVwUVbxeLNaXaCU6SplBUaRXeLpo=";
```
