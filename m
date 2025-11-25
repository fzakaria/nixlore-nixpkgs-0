From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate12: add build options, add mrtnvgr to maintainers
Date: Tue, 25 Nov 2025 11:54:26 +0000
Message-ID: <460260.rc2559716746@nixpkgs.nixlore.dev>
In-Reply-To: <460260.patch.a6aeea504d55@nixpkgs.nixlore.dev>
References: <460260@nixpkgs.nixlore.dev> <460260.patch.a6aeea504d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460260#discussion_r2559716746
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  sqlite,
> +
> +  buildStandalone ? true,
> +  buildVST3 ? true,
> +  buildLV2 ? true,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "gate12";

```suggestion
  pname = "gate12";
```
