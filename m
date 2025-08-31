From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] finit: init at 4.14
Date: Sun, 31 Aug 2025 19:21:16 +0000
Message-ID: <438981.rc2312596177@nixpkgs.nixlore.dev>
In-Reply-To: <438981.patch.d15a686e8d18@nixpkgs.nixlore.dev>
References: <438981@nixpkgs.nixlore.dev> <438981.patch.d15a686e8d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438981#discussion_r2312596177
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "finit";
> +  version = "4.14";
> +
> +  src = fetchFromGitHub {
> +    owner = "troglobit";
> +    repo = "finit";
> +    rev = version;

```suggestion
    tag = version;
```
