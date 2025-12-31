From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protege-distribution: 5.6.3 -> 5.6.8
Date: Wed, 31 Dec 2025 16:53:44 +0000
Message-ID: <474502.rc2655651444@nixpkgs.nixlore.dev>
In-Reply-To: <474502.patch.4cba3728a413@nixpkgs.nixlore.dev>
References: <474502@nixpkgs.nixlore.dev> <474502.patch.4cba3728a413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474502#discussion_r2655651444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege-distribution/package.nix b/pkgs/by-name/pr/protege-distribution/package.nix
> @@ -1,89 +1,178 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/protegeproject/protege-distribution/releases/download/protege-${version}/Protege-${version}-platform-independent.zip";
> -    sha256 = "08pr0rn76wcc9bczdf93nlshxbid4z4nyvmaz198hhlq96aqpc3i";
> +  src = fetchFromGitHub {
> +    owner = "protegeproject";
> +    repo = "protege";
> +    rev = version;

```suggestion
    tag = version;
```
