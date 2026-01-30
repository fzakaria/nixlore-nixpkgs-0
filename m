From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_transmission=5F4:_4.0.6_=E2=86=92_4.1.0?=
Date: Fri, 30 Jan 2026 13:06:07 +0000
Message-ID: <457906.rc2746177561@nixpkgs.nixlore.dev>
In-Reply-To: <457906.patch.540d7365649d@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev> <457906.patch.540d7365649d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906#discussion_r2746177561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/small/package.nix b/pkgs/by-name/sm/small/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "small";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "alandefreitas";
> +    repo = "small";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
