From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] andyetitmoves: switch to autoPatchelfHook, fix GL deps, remove bundled libs, add legacy compat wrapper
Date: Sat, 13 Jun 2026 12:46:37 +0000
Message-ID: <528027.rc3407971764@nixpkgs.nixlore.dev>
In-Reply-To: <528027.patch.2c27994ce138@nixpkgs.nixlore.dev>
References: <528027@nixpkgs.nixlore.dev> <528027.patch.2c27994ce138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528027#discussion_r3407971764
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/andyetitmoves/package.nix b/pkgs/by-name/an/andyetitmoves/package.nix
> @@ -37,45 +43,31 @@ stdenv.mkDerivation rec {
> [...]
> -              "0f14vrrbq05hsbdajrb5y9za65fpng1lc8f0adb4aaz27x7sh525"
> +              "sha256-RRSoTz/iK0VWU8AhRsOz1xWjfvJlZana0rAAvHLeJDg="
>              else
> -              "0mg41ya0b27blq3b5498kwl4rj46dj21rcd7qd0rw1kyvr7sx4v4";
> +              "sha256-ZJOuT95+Bp5Bw6exHIRshshMKJ8okbIGpuuIBZQP5FU=";
>          }
>      else
>        throw "And Yet It Moves nix package only supports linux and intel cpu's.";

```suggestion
      throw "`andyetitmoves`: only supports Linux on 32- or 64-bit x86.";
```
