From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.webio-api: init at 0.1.11
Date: Thu, 28 Aug 2025 19:07:26 +0000
Message-ID: <436658.rc2308303282@nixpkgs.nixlore.dev>
In-Reply-To: <436658.patch.a14a2d5e2967@nixpkgs.nixlore.dev>
References: <436658@nixpkgs.nixlore.dev> <436658.patch.a14a2d5e2967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436658#discussion_r2308303282
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14989,6 +14989,8 @@ self: super: with self; {
>  
>    python-watcherclient = callPackage ../development/python-modules/python-watcherclient { };
>  
> +  python-webio-api = callPackage ../development/python-modules/python-webio-api { };

```suggestion
  webio-api = callPackage ../development/python-modules/webio-api { };
```
