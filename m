From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud30: 30.0.15 -> 30.0.16
Date: Thu, 25 Sep 2025 20:04:06 +0000
Message-ID: <446065.rc2380205706@nixpkgs.nixlore.dev>
In-Reply-To: <446065.rc2380167503@nixpkgs.nixlore.dev>
References: <446065@nixpkgs.nixlore.dev> <446065.rc2380167503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446065#discussion_r2380205706
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -59,9 +59,10 @@ let
> [...]
>  {
>    nextcloud30 = generic {
> -    version = "30.0.15";
> -    hash = "sha256-8zVS0xhel60aX+V6Sf4rVaNh3I5Pkl+xK1kgR9Hw5qU=";
> +    version = "30.0.16";
> +    hash = "sha256-YjbUrna8REq7U0lLN4AxWheqxUrxtC4+/gzGvRnf8zA=";
>      packages = nextcloud30Packages;
> +    eol = true;

Well there will be no further releases for 30, so while this version is currently safe, anyone using it should upgrade. I don't see a benefit in delaying this, as it's literally the same version in the next batch and it will be just as much EOL then as now.
Thinking about this, it seems even better to mark it EOL early, so people are aware that they should upgrade. When done later, this version might already have some unpatched vulnerabilities. So it makes everyone upgrade earlier to a safe or at least upgradable version.
