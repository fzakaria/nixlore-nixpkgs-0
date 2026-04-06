From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qiling: 1.4.6 -> 1.4.7
Date: Mon, 06 Apr 2026 12:57:25 +0000
Message-ID: <506904.rc3039545257@nixpkgs.nixlore.dev>
In-Reply-To: <506904.patch.a8299ca0ec84@nixpkgs.nixlore.dev>
References: <506904@nixpkgs.nixlore.dev> <506904.patch.a8299ca0ec84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506904#discussion_r3039545257
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
> @@ -15,17 +16,20 @@
> [...]
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    hash = "sha256-B3p3Ve/mZvKZLbVlEjItS+O4tSYwJV7wSsj0gV/CZq8=";
>    };
>  
> +  build-system = [ poetry-core ];
> +
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
