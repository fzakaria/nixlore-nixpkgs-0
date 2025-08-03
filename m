From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontc: init at 0.3.0, googlesans-code: init at 6.000
Date: Sun, 03 Aug 2025 14:10:19 +0000
Message-ID: <430178.rc2249993439@nixpkgs.nixlore.dev>
In-Reply-To: <430178.patch.d8c4d45f7fa0@nixpkgs.nixlore.dev>
References: <430178@nixpkgs.nixlore.dev> <430178.patch.d8c4d45f7fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430178#discussion_r2249993439
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/googlesans-code/package.nix b/pkgs/by-name/go/googlesans-code/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "googlesans-code";
> +  version = "6.000";
> +
> +  src = fetchFromGitHub {
> +    owner = "googlefonts";
> +    repo = "googlesans-code";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
