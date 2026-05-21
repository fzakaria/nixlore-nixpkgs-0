From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gs1200-exporter: init at 2.11.12
Date: Thu, 21 May 2026 07:02:20 +0000
Message-ID: <505127.rc3279262015@nixpkgs.nixlore.dev>
In-Reply-To: <505127.patch.3803757a2c04@nixpkgs.nixlore.dev>
References: <505127@nixpkgs.nixlore.dev> <505127.patch.3803757a2c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505127#discussion_r3279262015
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gs1200-exporter/package.nix b/pkgs/by-name/gs/gs1200-exporter/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoModule rec {
> +  pname = "gs1200-exporter";
> +  version = "2.11.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "robinelfrink";
> +    repo = "gs1200-exporter";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
