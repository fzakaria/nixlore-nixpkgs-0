From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Mon, 13 Oct 2025 18:06:19 +0000
Message-ID: <435928.rc2427003512@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2427003512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-idl/package.nix b/pkgs/by-name/ta/tango-idl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tango-idl";
> +  version = "6.0.4";
> +
> +  src = fetchFromGitLab {
> +    owner = "tango-controls";
> +    repo = "tango-idl";
> +    rev = version;

```suggestion
    tag = version;
```
