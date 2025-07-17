From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox_decrypt: migrate firefox_decrypt to by-name
Date: Thu, 17 Jul 2025 14:24:29 +0000
Message-ID: <426117.rc2213504109@nixpkgs.nixlore.dev>
In-Reply-To: <426117.patch.7d8ab6ed0eb9@nixpkgs.nixlore.dev>
References: <426117@nixpkgs.nixlore.dev> <426117.patch.7d8ab6ed0eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426117#discussion_r2213504109
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox_decrypt/package.nix b/pkgs/by-name/fi/firefox_decrypt/package.nix
> @@ -1,28 +1,25 @@
> [...]
>    version = "1.1.1";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "unode";
> -    repo = pname;
> +    repo = "firefox_decrypt";
>      tag = "${version}";

```suggestion
    tag = version;
```
