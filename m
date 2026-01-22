From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-manager: init at 1.0.0
Date: Thu, 22 Jan 2026 18:34:57 +0000
Message-ID: <482378.rc2718120945@nixpkgs.nixlore.dev>
In-Reply-To: <482378.patch.2d8e5426896e@nixpkgs.nixlore.dev>
References: <482378@nixpkgs.nixlore.dev> <482378.patch.2d8e5426896e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482378#discussion_r2718120945
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/system-manager/package.nix b/pkgs/by-name/sy/system-manager/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "system-manager";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "numtide";
> +    repo = "system-manager";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
is safer
