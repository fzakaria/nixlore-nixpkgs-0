From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] canaille: 0.0.74 -> 0.2.1
Date: Tue, 28 Oct 2025 12:59:03 +0000
Message-ID: <456442.rc2469487409@nixpkgs.nixlore.dev>
In-Reply-To: <456442.patch.f2045ca907ce@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev> <456442.patch.f2045ca907ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442#discussion_r2469487409
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scim2-models/default.nix b/pkgs/development/python-modules/scim2-models/default.nix
> @@ -3,26 +3,26 @@
> [...]
>    pname = "scim2-models";
> -  version = "0.4.1";
> +  version = "0.5.0";
>  
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";
> +  disabled = pythonOlder "3.10";

```suggestion
```

We don't have anything older than that.
