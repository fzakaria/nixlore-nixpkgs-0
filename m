From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xcaplib: init at 2.0.1-unstable-2025-03-20
Date: Sun, 27 Jul 2025 18:38:11 +0000
Message-ID: <428902.rc2234091482@nixpkgs.nixlore.dev>
In-Reply-To: <428902.patch.3084dc1a0077@nixpkgs.nixlore.dev>
References: <428902@nixpkgs.nixlore.dev> <428902.patch.3084dc1a0077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428902#discussion_r2234091482
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xcaplib/default.nix b/pkgs/development/python-modules/xcaplib/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = {
> +    description = "XCAP (RFC4825) client library";
> +    homepage = "https://github.com/AGProjects/python3-xcaplib";
> +    license = lib.licenses.lgpl21Plus;
> +    teams = [
> +      lib.teams.ngi
> +    ];
> +    maintainers = [ lib.maintainers.ethancedwards8 ];

```suggestion
    maintainers = [ lib.maintainers.ethancedwards8 ];
    mainProgram = "xcapclient3";
```
https://github.com/AGProjects/python3-xcaplib/blob/925846f2520d823f0b83279ceca6202808a4ca4f/setup.py#L27
