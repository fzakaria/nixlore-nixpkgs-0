From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmtrust: 0.1.1 -> 0.2.0
Date: Mon, 31 Aug 2026 19:11:27 +0000
Message-ID: <551739.rc3897548769@nixpkgs.nixlore.dev>
In-Reply-To: <551739.patch.3cb07e7cd2d9@nixpkgs.nixlore.dev>
References: <551739@nixpkgs.nixlore.dev> <551739.patch.3cb07e7cd2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551739#discussion_r3897548769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmtrust/package.nix b/pkgs/by-name/nm/nmtrust/package.nix
> @@ -14,16 +14,16 @@
> [...]
>    __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "brett";
>      repo = "nmtrust-nix";
> -    rev = "v0.1.1";
> -    hash = "sha256-niCbYxeunNxfkM/HEUiMAvwiholR0nmEPqssOOl9Qvo=";
> +    rev = "v0.2.0";

```suggestion
    rev = "v${finalAttrs.version}";
```
