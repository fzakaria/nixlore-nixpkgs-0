From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrecorder: init at 1.17.1
Date: Mon, 29 Jun 2026 22:27:32 +0000
Message-ID: <496260.rc3495053914@nixpkgs.nixlore.dev>
In-Reply-To: <496260.patch.87d3b7d685df@nixpkgs.nixlore.dev>
References: <496260@nixpkgs.nixlore.dev> <496260.patch.87d3b7d685df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496260#discussion_r3495053914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrecorder/package.nix b/pkgs/by-name/la/labrecorder/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  qt6,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  pname = "labrecorder";
> +  version = "1.17.1";

```suggestion
  pname = "labrecorder";
  version = "1.17.1";

  __structuredAttrs = true;
  strictDeps = true;
```
