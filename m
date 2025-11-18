From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator-cli: init at 0.6.2
Date: Tue, 18 Nov 2025 23:01:34 +0000
Message-ID: <462118.rc2539886542@nixpkgs.nixlore.dev>
In-Reply-To: <462118.patch.46fb0c6a4b06@nixpkgs.nixlore.dev>
References: <462118@nixpkgs.nixlore.dev> <462118.patch.46fb0c6a4b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462118#discussion_r2539886542
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptomator-cli/package.nix b/pkgs/by-name/cr/cryptomator-cli/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +maven.buildMavenPackage rec {
> +  pname = "cryptomator-cli";
> +  version = "0.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cryptomator";
> +    repo = "cli";
> +    rev = version;

```suggestion
    tag = version;
```
