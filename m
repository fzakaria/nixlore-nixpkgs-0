From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: 0-unstable-2025-06-25 -> 2025-09-27
Date: Sun, 08 Nov 2026 16:22:03 +0000
Message-ID: <584981.rc4506901914@nixpkgs.nixlore.dev>
In-Reply-To: <584981.patch.739d35f7ca24@nixpkgs.nixlore.dev>
References: <584981@nixpkgs.nixlore.dev> <584981.patch.739d35f7ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584981#discussion_r4506901914
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/fteqw/package.nix b/pkgs/by-name/ft/fteqw/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fteqw";
> +  version = version;
> +
> +  src = fetchFromGitHub {
> +    owner = "fte-team";
> +    repo = "fteqw";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
