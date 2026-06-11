From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Thu, 11 Jun 2026 18:22:55 +0000
Message-ID: <525155.rc3398190756@nixpkgs.nixlore.dev>
In-Reply-To: <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev> <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#discussion_r3398190756
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -104,7 +108,7 @@ buildPythonPackage (finalAttrs: {
>        ;
>      inherit pnpm;
>      fetcherVersion = 3;
> -    hash = "sha256-pZCYtWFNlrcRFomx6HbO0zySOyifO3n/ffzx59pS/A8=";
> +    hash = "sha256-bJbzDjN3CoJYiRmF55a+skI1bwm2mh8YUifJ55UsjqI=";
>    };

```suggestion
  env = {
    CI = "true";
  };
```
