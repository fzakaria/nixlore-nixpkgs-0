From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracula-theme: reinstate at 4.0.0-unstable
Date: Sun, 02 Aug 2026 15:20:36 +0000
Message-ID: <548380.rc3699495915@nixpkgs.nixlore.dev>
In-Reply-To: <548380.patch.7d5335b38ff8@nixpkgs.nixlore.dev>
References: <548380@nixpkgs.nixlore.dev> <548380.patch.7d5335b38ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548380#discussion_r3699495915
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracula-theme/package.nix b/pkgs/by-name/dr/dracula-theme/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +let
> +  themeName = "Dracula";
> +  version = "4.0.0-unstable-2026-03-01";
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "dracula-theme";
> +  inherit version;
> +

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```
