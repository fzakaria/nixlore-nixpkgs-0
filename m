From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fladder: init at 0.9.0
Date: Thu, 18 Sep 2025 22:09:10 +0000
Message-ID: <432313.rc2361290841@nixpkgs.nixlore.dev>
In-Reply-To: <432313.patch.842e2f772d70@nixpkgs.nixlore.dev>
References: <432313@nixpkgs.nixlore.dev> <432313.patch.842e2f772d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432313#discussion_r2361290841
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +flutter.buildFlutterApplication rec {
> +  pname = "fladder";
> +  version = "0.7.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "DonutWare";
> +    repo = "Fladder";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
