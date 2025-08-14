From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.youtube-transcript-api: 1.0.3 -> 1.2.2
Date: Thu, 14 Aug 2025 12:41:52 +0000
Message-ID: <430785.rc2276521500@nixpkgs.nixlore.dev>
In-Reply-To: <430785.patch.47793475149c@nixpkgs.nixlore.dev>
References: <430785@nixpkgs.nixlore.dev> <430785.patch.47793475149c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430785#discussion_r2276521500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/youtube-transcript-api/default.nix b/pkgs/development/python-modules/youtube-transcript-api/default.nix
> @@ -40,6 +40,14 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = [
> +    "test_fetch__create_consent_cookie_if_needed"

```suggestion
    # fail with various assertions around numbers
    "test_fetch__create_consent_cookie_if_needed"
```
