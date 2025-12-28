From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: init at 0.13.0
Date: Sun, 28 Dec 2025 17:48:42 +0000
Message-ID: <474652.rc2649837420@nixpkgs.nixlore.dev>
In-Reply-To: <474652.patch.082e5c895195@nixpkgs.nixlore.dev>
References: <474652@nixpkgs.nixlore.dev> <474652.patch.082e5c895195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474652#discussion_r2649837420
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildGoModule {
> +  inherit pname version src;
> +
> +  vendorHash = "sha256-d8QP6k7vEX0jBcpIMZymgOFYyKqGhND4Xa+mANg172s=";
> +
> +  meta = {
> +    description = "Server to communicate with the FindMyDevice app and save the latest (encrypted) location";
> +    homepage = "https://fmd-foss.org/";

```suggestion
    homepage = "https://fmd-foss.org/";
    downloadPage = "https://gitlab.com/fmd-foss/fmd-server";
    teams = [ lib.teams.ngi ];
```
this is an NGI package so the ngi team will be interested in helping maintain it:
https://nlnet.nl/project/FMD/

CC: @eljamm @Prince213
