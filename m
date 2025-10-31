From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth-oauthlib: 1.2.2 -> 1.2.3
Date: Fri, 31 Oct 2025 05:11:52 +0000
Message-ID: <457156.rc2480182743@nixpkgs.nixlore.dev>
In-Reply-To: <457156.patch.9b841a5074c3@nixpkgs.nixlore.dev>
References: <457156@nixpkgs.nixlore.dev> <457156.patch.9b841a5074c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457156#discussion_r2480182743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
> @@ -13,14 +13,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "googleapis";
>      repo = "google-auth-library-python-oauthlib";
>      rev = "v${version}";
> -    sha256 = "sha256-nkXS1vNsq7k30EmNHclRblsmGTMYuIAaHuaVDORqRmc=";
> +    sha256 = "sha256-1BBtEZfCVTLnbIJQV2o0uXNuAic/ArmgHoAIIJVKRrg=";

```suggestion
    hash = "sha256-1BBtEZfCVTLnbIJQV2o0uXNuAic/ArmgHoAIIJVKRrg=";
```
