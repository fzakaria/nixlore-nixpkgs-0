From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cfait: init at 1.2.0
Date: Sun, 25 Oct 2026 13:16:29 +0000
Message-ID: <575223.rc4370967579@nixpkgs.nixlore.dev>
In-Reply-To: <575223.patch.a067232781dd@nixpkgs.nixlore.dev>
References: <575223@nixpkgs.nixlore.dev> <575223.patch.a067232781dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575223#discussion_r4370967579
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  openssl,
> +  cacert,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "cfait";
> +  version = "1.2.1";

```suggestion
  pname = "cfait";
  version = "1.2.1";
  __structuredAttrs = true;
```
