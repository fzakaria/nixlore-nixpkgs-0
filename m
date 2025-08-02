From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BK7231GUIFlashTool: init at 50
Date: Sat, 02 Aug 2025 06:21:36 +0000
Message-ID: <430231.rc2249140763@nixpkgs.nixlore.dev>
In-Reply-To: <430231.patch.494e60faa8ff@nixpkgs.nixlore.dev>
References: <430231@nixpkgs.nixlore.dev> <430231.patch.494e60faa8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430231#discussion_r2249140763
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/BK7231GUIFlashTool/package.nix b/pkgs/by-name/bk/BK7231GUIFlashTool/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "BK7231GUIFlashTool";
> +  version = "50";
> +
> +  src = fetchFromGitHub {
> +    owner = "openshwprojects";
> +    repo = "BK7231GUIFlashTool";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
