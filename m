From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcdps-log-manager: init at 1.15
Date: Fri, 06 Feb 2026 15:37:28 +0000
Message-ID: <486947.rc2774750267@nixpkgs.nixlore.dev>
In-Reply-To: <486947.patch.168064f4c821@nixpkgs.nixlore.dev>
References: <486947@nixpkgs.nixlore.dev> <486947.patch.168064f4c821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486947#discussion_r2774750267
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcdps-log-manager/package.nix b/pkgs/by-name/ar/arcdps-log-manager/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "arcdps-log-manager";
> +  version = "1.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "gw2scratch";
> +    repo = "evtc";
> +    rev = "manager-v${version}";

```suggestion
    tag = "manager-v${version}";
```
https://github.com/NixOS/nixpkgs/blob/13e993d192d31da04704befee540609497cb6809/doc/build-helpers/fetchers.chapter.md?plain=1#L770-L771
