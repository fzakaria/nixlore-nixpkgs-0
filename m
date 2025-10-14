From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-kiosk: init at 0.25.0
Date: Tue, 14 Oct 2025 13:06:27 +0000
Message-ID: <451925.rc2429096233@nixpkgs.nixlore.dev>
In-Reply-To: <451925.patch.e25088272415@nixpkgs.nixlore.dev>
References: <451925@nixpkgs.nixlore.dev> <451925.patch.e25088272415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451925#discussion_r2429096233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +buildGoModule rec {
> +  pname = "immich-kiosk";
> +  version = "0.25.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "damongolding";
> +    repo = "immich-kiosk";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
