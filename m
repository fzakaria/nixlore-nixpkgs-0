From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niri-sidebar: init at 0.4.0
Date: Wed, 26 Aug 2026 03:34:40 +0000
Message-ID: <556573.rc3859431479@nixpkgs.nixlore.dev>
In-Reply-To: <556573.patch.be7136282d3d@nixpkgs.nixlore.dev>
References: <556573@nixpkgs.nixlore.dev> <556573.patch.be7136282d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556573#discussion_r3859431479
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri-sidebar/package.nix b/pkgs/by-name/ni/niri-sidebar/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.4.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Vigintillionn";
> +    repo = "niri-sidebar";
> +    tag = "v${version}";

Having finalAttrs requires this to change as well
```suggestion
    tag = "v${finalAttrs.version}";
```
