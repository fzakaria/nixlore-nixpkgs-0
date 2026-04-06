From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qiling: 1.4.6 -> 1.4.7
Date: Mon, 06 Apr 2026 12:58:42 +0000
Message-ID: <506904.rc3039550173@nixpkgs.nixlore.dev>
In-Reply-To: <506904.patch.a8299ca0ec84@nixpkgs.nixlore.dev>
References: <506904@nixpkgs.nixlore.dev> <506904.patch.a8299ca0ec84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506904#discussion_r3039550173
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
> @@ -15,17 +16,20 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-l3WQBlJic4lXCe5Z1FmoxaqOblE7uAaW2gG/nTn84Kc=";
> +  src = fetchFromGitHub {
> +    owner = "qilingframework";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
