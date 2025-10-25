From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbbec-sdk: init at 1.10.27
Date: Sat, 25 Oct 2025 02:20:47 +0000
Message-ID: <454259.rc2462355778@nixpkgs.nixlore.dev>
In-Reply-To: <454259.patch.dbf277a49d31@nixpkgs.nixlore.dev>
References: <454259@nixpkgs.nixlore.dev> <454259.patch.dbf277a49d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454259#discussion_r2462355778
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbbec-sdk/package.nix b/pkgs/by-name/or/orbbec-sdk/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "OrbbecSDK";
> +  version = "1.10.27";
> +
> +  src = fetchFromGitHub {
> +    owner = "orbbec";
> +    repo = "OrbbecSDK";
> +    rev = "v1.10.27";

```suggestion
    tag = "v${version}";
```
