From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rassumfrassum: init at 0.3.3
Date: Sun, 14 Dec 2025 17:11:56 +0000
Message-ID: <470255.rc2617332975@nixpkgs.nixlore.dev>
In-Reply-To: <470255.patch.e84c95f6240d@nixpkgs.nixlore.dev>
References: <470255@nixpkgs.nixlore.dev> <470255.patch.e84c95f6240d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470255#discussion_r2617332975
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rassumfrassum/package.nix b/pkgs/by-name/ra/rassumfrassum/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +let
> +  pname = "rassumfrassum";
> +  version = "0.2.1";
> +in
> +python3Packages.buildPythonApplication {
> +  inherit pname version;

```suggestion
  pname = "rassumfrassum";
  inherit version;
```
since pname is only used once, it can probably just be inlined here.
